From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper should respect positional arguments after end of options
Date: Fri, 28 Apr 2023 02:45:19 +0000
Message-ID: <228136.c1526903223@nixpkgs.nixlore.dev>
In-Reply-To: <228136@nixpkgs.nixlore.dev>
References: <228136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228136#issuecomment-1526903223
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @rrbutani! I'm giving this a go now. If it's OK I might leave the PR to you, as I don't know if I have the bash skills to properly see it through.

![image](https://user-images.githubusercontent.com/857308/235041704-a05670b4-701e-480b-9d4a-a620eeea35b1.png "The output of nix-output-monitor showing a large build tree of pending bootstrap packages, ending with clang-wrapper")

...

Ah, looks like it's not quite right. I guess removing things from params makes the next iteration of the loop unhappy

```
$ NIX_DEBUG=1 clang -- a.c
/nix/store/pa6jkx52y72a79gm7d223zm3gq14lhnb-clang-wrapper-15.0.7/bin/clang: line 40: params[n]: unbound variable
```
