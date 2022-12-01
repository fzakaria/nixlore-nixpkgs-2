From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: syncthing: add support for untrusted folders
Date: Thu, 01 Dec 2022 11:31:11 +0000
Message-ID: <121286.c1333624910@nixpkgs.nixlore.dev>
In-Reply-To: <121286@nixpkgs.nixlore.dev>
References: <121286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121286#issuecomment-1333624910
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@senorsmile unluckily I had to stop.
I'm working here: https://github.com/zarelit/nixpkgs/tree/syncthing_untrusted_nodes
at present I only managed to move the tests in their own directory and create a test that actually use the declarative features of the module

the current implementation directly translates the attrset into a POSTable config so we actually need to add a step where we add the password in the json.
My idea was to use jq a second time and replace placeholder passwords with jq variables. jq is able to read the files with the passwords using `--rawfile`
