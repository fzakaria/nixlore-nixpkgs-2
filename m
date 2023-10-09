From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] DCGM: 3.1.8 -> 3.2.5
Date: Mon, 09 Oct 2023 20:58:17 +0000
Message-ID: <260056.c1753853731@nixpkgs.nixlore.dev>
In-Reply-To: <260056@nixpkgs.nixlore.dev>
References: <260056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260056#issuecomment-1753853731
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae I've considered that, but I don't have concrete evidence that things are sure to fail when the versions aren't aligned. It's *probably* safe to say that `prometheus-dcgm-exporter` won't support *newer* versions of `dcgm` but may support older ones.

Also worth noting is that `prometheus-dcgm-exporter` can sometimes lag behind `dgcm` by several weeks or more. Do we want to systematically force `dcgm` to only update with or after `prometheus-dcgm-exporter`?

Another option would be to actually have `prometheus-dcgm-exporter` override the version and hash used for `dcgm` such that they are guaranteed to align, even if that dependency isn't strictly the same as `dcgm`... but that seems like it could be hairy in other ways. You'd need to make sure you used `prometheus-dcgm-exporter.dcgm` instead of `dcgm` if deploying services/modules.

Perhaps the *best* solution is to get `prometheus-dcgm-exporter`'s tests working somehow so that we can simply let failing tests tell us when something is actually broken.
