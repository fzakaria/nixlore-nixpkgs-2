From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earthly: init at 0.5.11
Date: Mon, 10 May 2021 13:15:56 +0000
Message-ID: <121524.c836686357@nixpkgs.nixlore.dev>
In-Reply-To: <121524@nixpkgs.nixlore.dev>
References: <121524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121524#issuecomment-836686357
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, I did some quick tests, it looks like I have a new tool in my toolbox.
> The only thing I think would help is a post-installation phase to rename `debugger` and` shellrepeater` to something like `earthly- *` to not collide with other random binaries.

How I could make this? I'm pretty new to Nix derivations.

I tried:
```nix
postInstall = ''
  mv $src/cmd/debugger $src/cmd/earthly-debugger
  mv $src/cmd/shellrepeater $src/cmd/earthly-shellrepeater
'';
```

But this obviously fails with `Permisson denied`.

the `$out` directory isn't only for the binary output?
