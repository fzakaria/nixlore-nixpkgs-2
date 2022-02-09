From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget2nix: init at unstable-2022-02-08
Date: Wed, 09 Feb 2022 23:08:14 +0000
Message-ID: <158739.c1034293566@nixpkgs.nixlore.dev>
In-Reply-To: <158739@nixpkgs.nixlore.dev>
References: <158739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158739#issuecomment-1034293566
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, I really appreciate it!

I do have a bit of a concern with this PR, that being the accessibility of changing this program vs the current shell script. From what I understand they're not very different functionality wise, but this program a fair bit more complicated and has many more dependencies. I think this could hurt potential future contributers from changing it's behaviour, it's a lot less accessible than the script we use right now. That also has it's source in nixpkgs, which I think makes a lot of sense seeing how it is only really used by `buildDotnetModule`.

The functionality this program adds (the custom URLs) should be fairly trivial to implement in the current script. Because of the smaller dependency chain, the simplicity, and the code being more centralised, I think doing that is a better option.

I would love some more opinions on this though!

cc @prusnak @SuperSandro2000
