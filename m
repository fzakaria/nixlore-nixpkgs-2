From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 19:40:02 +0000
Message-ID: <245005.rc1430575007@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.8fc2690b73a3@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.8fc2690b73a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1430575007
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/monado.nix b/nixos/tests/monado.nix
> @@ -0,0 +1,39 @@
> [...]
> +      machine.succeed("loginctl enable-linger alice")
> +      machine.wait_for_unit("user@${userId}.service")
> +
> +      machine.wait_for_unit("monado.socket", "alice")
> +      machine.systemctl("start monado.service", "alice")
> +      machine.wait_for_unit("monado.service", "alice")
> +
> +      machine.succeed("su -- alice -c env XDG_RUNTIME_DIR=${runtimePath} openxr_runtime_list")

Could we test defaultRuntime here aswell?

```suggestion
      machine.succeed("su -- alice -c openxr_runtime_list")
```
