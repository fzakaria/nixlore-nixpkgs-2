From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mujoco: init at 2.3.0
Date: Sat, 29 Oct 2022 16:05:01 +0000
Message-ID: <198145.rc1008723177@nixpkgs.nixlore.dev>
In-Reply-To: <198145.patch.97c4e240a872@nixpkgs.nixlore.dev>
References: <198145@nixpkgs.nixlore.dev> <198145.patch.97c4e240a872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198145#discussion_r1008723177
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    ln -s ${tinyxml2} build/_deps/tinyxml2-src
> +  '';
> +
> +  meta = {
> +    description = "Multi-Joint dynamics with Contact. A general purpose physics simulator.";
> +    homepage = "https://mujoco.org/";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.samuela ];

```suggestion
  meta = with lib; {
    description = "Multi-Joint dynamics with Contact. A general purpose physics simulator.";
    homepage = "https://mujoco.org/";
    license = licenses.asl20;
    maintainers = with maintainers; [ samuela ];
```
