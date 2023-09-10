From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to insert kernel parameters with spaces in them
Date: Sun, 10 Sep 2023 06:49:16 +0000
Message-ID: <254331.c1712731786@nixpkgs.nixlore.dev>
In-Reply-To: <254331@nixpkgs.nixlore.dev>
References: <254331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254331#issuecomment-1712731786
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You didn't provide a configuration fragment so we can see what you tried, so I can only guess that you wrote:

```
boot.kernelParams = ["foo=foo bar"];
```

Instead of:

```
boot.kernelParams = ["foo=\"foo bar\""];
```

There is a hint of this in the error message, my read of it is "you quotes inside the string", and that's not what is shown where it says `in /etc/nixos/configuration.nix: "acpi_osi=!Windows 2020"`.

Please can I request a paste of the terminal output rather than a screenshot. A screenshot means it won't be searchable, and it's more awkward for someone wanting to copy-paste fragments of text from it.
