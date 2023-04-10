From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Mon, 10 Apr 2023 22:04:54 +0000
Message-ID: <212328.c1502386399@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-1502386399
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agreed that this would be neat. is depot_tools a package set?

`depot_tools` is a special Git repo of a collection of config files, scripts, and other things which allows for downloading source code from Google's own infrastructure and stuff. It's not really a package set but it also kinda is like one.

> How is this going to be integrated to our flutter package btw?

The engine ships with a few executables which can be used independently of the tool. However, there's 2 ways of using custom engine builds with the tool.

1. Specify the source and built engine through environmental variables
2. Specify the source and built engine through command line arguments

I was thinking we could add a nullable attribute to the package creation method for the Flutter tool. If it is `null`, then the tool will default to downloading the engine like normal. If it is not null, that must be the engine derivation. Then we could use `${engine}/lib/flutter-engine/out/${engine.targetDir}` and `${engine.src}` for the values we pass as environmental variables and the tool should just work.
