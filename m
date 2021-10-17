From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslimitchecker: init at 12.0.0
Date: Sun, 17 Oct 2021 07:08:49 +0000
Message-ID: <141518.rc730366762@nixpkgs.nixlore.dev>
In-Reply-To: <141518.rc730291649@nixpkgs.nixlore.dev>
References: <141518@nixpkgs.nixlore.dev> <141518.rc730291649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141518#discussion_r730366762
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslimitchecker/default.nix b/pkgs/tools/admin/awslimitchecker/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jantman";
> +    repo = "awslimitchecker";
> +    rev = version;
> +    sha256 = "1p6n4kziyl6sfq7vgga9v88ddwh3sgnfb1m1cx6q25n0wyl7phgv";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

Given the adjustment above, this can now be

```suggestion
  propagatedBuildInputs = with pkgs.python3Packages; [
```

Though now we're duplicating `with pkgs` here and below - hence why I had this placed at the top instead.

Ah - found something simpler instead - will post in the previous thread.  Thanks!
