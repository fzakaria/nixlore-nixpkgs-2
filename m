From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhdl-ls: init at 0.64.0
Date: Wed, 22 Mar 2023 12:14:52 +0000
Message-ID: <222395.rc1144714678@nixpkgs.nixlore.dev>
In-Reply-To: <222395.patch.b6a8afe44838@nixpkgs.nixlore.dev>
References: <222395@nixpkgs.nixlore.dev> <222395.patch.b6a8afe44838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222395#discussion_r1144714678
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vhdl-ls/default.nix b/pkgs/development/tools/language-servers/vhdl-ls/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "a fast VHDL language server";
> +    homepage = "https://github.com/VHDL-LS/rust_hdl";
> +    license = licenses.mpl20;
> +    mainProgram = "vhdl_ls";
> +    maintainers = with maintainers; [ doronbehar ];

```suggestion
    maintainers = [ lib.maintainers.doronbehar ];
```
Reasoning for avoiding `with`:
  - https://github.com/atorres1985-contrib/nixpkgs/commit/451dfa6d84586b5cb83e6a7254689dff66b4523a
