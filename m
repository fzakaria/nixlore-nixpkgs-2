From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3sup: init at 0.11.3
Date: Sun, 13 Feb 2022 04:16:05 +0000
Message-ID: <159589.rc805240677@nixpkgs.nixlore.dev>
In-Reply-To: <159589.patch.dbd0e399b23a@nixpkgs.nixlore.dev>
References: <159589@nixpkgs.nixlore.dev> <159589.patch.dbd0e399b23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159589#discussion_r805240677
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3sup/default.nix b/pkgs/applications/networking/cluster/k3sup/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alexellis/k3sup";
> +    description = "Bootstrap Kubernetes with k3s over SSH";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ welteki ];
> +    platforms = [

My understanding is that `platforms.linux ++ platforms.darwin` is the default if platforms is not defined, so platforms doesn't need to be set (per https://github.com/NixOS/nixpkgs/pull/153464). Or is it that the arm6/7 arch's not included by default?
