From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_puppet-bolt:_3.19.0_=E2=86=92_3.24.0?=
Date: Mon, 25 Jul 2022 13:15:15 +0000
Message-ID: <181926.rc928871114@nixpkgs.nixlore.dev>
In-Reply-To: <181926.rc928280595@nixpkgs.nixlore.dev>
References: <181926@nixpkgs.nixlore.dev> <181926.rc928280595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181926#discussion_r928871114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/puppet/puppet-bolt/default.nix b/pkgs/tools/admin/puppet/puppet-bolt/default.nix
> @@ -1,13 +1,36 @@
> [...]
> +  passthru.updateScript = bundlerUpdateScript "puppet-bolt";
> +
> +  meta = with lib; {
> +    description = "Execute commands remotely over SSH and WinRM";
> +    homepage = "https://github.com/puppetlabs/bolt";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ uvnikita ];
> +    mainProgram = "bolt";

bundlerApp is not a real package thats why it is not working. Will be fixed universally with #182816

In the meantime you can squash all the commits.
