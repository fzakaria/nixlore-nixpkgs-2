From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: keycloak-10.0.2: 1 advisory [7.5]
Date: Sun, 15 Nov 2020 09:22:46 +0000
Message-ID: <99794.c727540146@nixpkgs.nixlore.dev>
In-Reply-To: <99794@nixpkgs.nixlore.dev>
References: <99794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99794#issuecomment-727540146
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the upgrade guides I don't see breaking changes noted. _However_, there is an extensive migration guide that is rather non-declarative (finish/remove all open transactions, back up the configuration and database, copy over custom module/config/etc, and run upgrade script).

In this specific case, there seem to be few breaking changes:
- the `token_introspection_endpoint` has been removed
- unspecified changes to the `standalone(-ha).xml`/`domain.xml` configuration files
- migration of Instagram IdP API (however, if this was the only integration it required login and action prior to 2020-10-01, which has passed)
- changes related to using Infinispan for cross datacenter replication
- (non-breaking, but visible) changes to default connection pool size (20->100) and default http(s) timeout (120 ->30)


Given the CVE is a DOS, I'd like more input before pushing this change.


Additionally, given the major version upgrade pattern keycloak utilizes, with provided manual upgrade scripts, should we consider packaging multiple versions concurrently (v10, v11, etc)? 
I've seen this model for `terraform`, as an example, where `terraform_0_11` and `terraform_0_12` are both available (providing a simpler upgrade path and allowing installation of both during migration). I'm not entirely sure what the nix(os) preferred pattern is here.

@talyz , @bbigras , any thoughts?



[Edit- references]
- change log: https://www.keycloak.org/docs/latest/upgrading/#migrating-to-11-0-1
- v11 blog post: https://www.keycloak.org/2020/07/keycloak-1100-released.html
- upgrade guide: https://www.keycloak.org/docs/latest/upgrading/#_install_new_version
