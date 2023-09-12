From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv fails if Gemfile uses File.read to read ruby version from .ruby-version
Date: Tue, 12 Sep 2023 03:33:47 +0000
Message-ID: <181693.c1714911132@nixpkgs.nixlore.dev>
In-Reply-To: <181693@nixpkgs.nixlore.dev>
References: <181693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181693#issuecomment-1714911132
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy Thanks for the suggestion. However I am new enough to nix that I don't know how I would use runCommand for that. I've used postPatch + substituteInPlace for workarounds where I need to modify the source code for reasons that are outside of my control. But I'm don't think I can pass a postPatch hook to bundlerEnv right?

I've submitted a potential fix, letting the user specify additional files to be copied into the store where the Gemfile and Gemfile.lock are so that the ruby version can be determined as a result of evaluating the Gemfile. Let me know what you think :pray:
