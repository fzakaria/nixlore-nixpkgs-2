From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Mon, 23 Nov 2020 13:51:34 +0000
Message-ID: <104667.rc528716734@nixpkgs.nixlore.dev>
In-Reply-To: <104667.rc528693423@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.rc528693423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r528716734
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -1,30 +1,79 @@
> [...]
> +    if [[ -n "$provider_name" ]]; then
> +      echo "ERROR: provider name was passed two times: '$provider_name' and '$1'"
> +      echo "Use --help for more info"
> +      exit 1
> +    fi
> +    provider_name=$1
> +    shift
> +  esac

I find it generally clearer to deal with shifting per argument as the number of shifts might vary per flag (not here though). YMMV.
