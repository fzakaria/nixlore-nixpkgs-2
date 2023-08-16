From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 16 Aug 2023 17:00:48 +0000
Message-ID: <249387.r1581064890@nixpkgs.nixlore.dev>
In-Reply-To: <249387@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#pullrequestreview-1581064890
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :heavy_check_mark: 

`tfplugindocs generate` works when compiling the `terraform-provider-random` Terraform plugin.

It only works if `go` and `terraform` binaries are already in the path.

I'm not sure, but maybe we should consider:

* adding them as runtime dependencies in the `propagatedBuildInputs` list
* use `wrapProgram` to ensure these binaries are in the `PATH`
 
What do you think?

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
