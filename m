From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Wed, 24 Jan 2024 18:22:45 +0000
Message-ID: <239384.c1908687770@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1908687770
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revisiting the Fyrox/crane [issue](https://github.com/ipetkov/crane/discussions/329) mentioned above [the following comment](https://github.com/ipetkov/crane/discussions/329#discussioncomment-5978889) **also seems to [fix my test repo](https://github.com/cpick/wezterm-build-error/blob/bc05da2d7c1b0cfa9248c8ac3b5e39b4e2689269/flake.nix#L17)**:
> thanks for the hint @reckenrode, adding libsystem to `buildInputs` fixes the issue for me. here are the nix files for the default template
> 
> `default.nix`
> 
> ```nix
>   ...
>   buildInputs = [
>     ...
>     darwin.apple_sdk_11_0.Libsystem
>   ];
>   ...
> ```

@reckenrode's [reply](https://github.com/ipetkov/crane/discussions/329#discussioncomment-5979131) likely applies here as well:
> It probably shouldn’t be necessary to manually specify Libsystem. That would be like having to provide glibc explictly on Linux.

I suspect there's a *right* way to fix this in `rustPlatform`, but in the meantime I'm going to see if I can make progress on WezTerm using a workaround like the above.
