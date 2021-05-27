From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nixos-manual.yml: add permisssions so action runs don't require approval
Date: Thu, 27 May 2021 22:05:52 +0000
Message-ID: <124586.rc641001483@nixpkgs.nixlore.dev>
In-Reply-To: <124586.patch.5c93500301e3@nixpkgs.nixlore.dev>
References: <124586@nixpkgs.nixlore.dev> <124586.patch.5c93500301e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124586#discussion_r641001483
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nixos-manual.yml b/.github/workflows/nixos-manual.yml
> @@ -1,7 +1,9 @@
>  name: NixOS manual checks
>  
> +permissions: read-all
> +
>  on:
> -  pull_request:
> +  pull_request_target:

Need to update `checkout` as well.

```yaml
    - uses: actions/checkout@v2
      with:
        # pull_request_target checks out the base branch by default
        ref: refs/pull/${{ github.event.pull_request.number }}/merge
```
