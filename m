From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 20 Sep 2023 19:56:47 +0000
Message-ID: <256307.c1728343843@nixpkgs.nixlore.dev>
In-Reply-To: <256307@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#issuecomment-1728343843
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terraform package mostly did that because in the past we had multiple versions of Terraform, but now that we only have Terraform 1, this is no longer necessary due to [Terraform v1 compatibility promises](https://developer.hashicorp.com/terraform/language/v1-compatibility-promises).

That said, I have no idea what sort of compatibility promises OpenTofu will have, but I think that major breaking changes in a popular programming language are pretty universally understood as a bad idea after Python 3.

I think `opentofu` as a package name (with no namespacing, not `opentofu.opentofu`) sounds right to me, and if branching will be necessary, we could call packages `opentofu_2` or something like that.

Note that `terraform`/`terraform_1` is defined as `(callPackage ../applications/networking/cluster/terraform { }).terraform_1` (using `inherit` syntax).
