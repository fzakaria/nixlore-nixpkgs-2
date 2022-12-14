From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd with AD stopped working after upgrading to 22.11
Date: Wed, 14 Dec 2022 13:05:41 +0000
Message-ID: <204993.c1351320080@nixpkgs.nixlore.dev>
In-Reply-To: <204993@nixpkgs.nixlore.dev>
References: <204993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204993#issuecomment-1351320080
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two issues, one is a local configuration problem in my companies AD. This issue was resolved by putting `ad_enable_dns_sites = false`, but keeping the `_srv_` for `ad_server`.

However, the second issue remains: the sssd_be process for the ad is terminated regularly: `Child [12843] ('<AD_FQDN>':'%BE_<AD_FQDN>') terminated with signal [6]`
