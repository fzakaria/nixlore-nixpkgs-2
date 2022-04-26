From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Tue, 26 Apr 2022 08:38:21 +0000
Message-ID: <164879.c1109515946@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1109515946
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro the failures locally, interestingly if I disable the check phase and use the binary to run the test case it works, but inside the test suite it's getting killed:
```
uribaghin@Uris-MBP> /nix/store/ska46hqdipr7c1m7i5l6jgb9pf4xc84d-proj-9.0.0/bin/proj +ellps=WGS84 +proj=ob_tran +o_proj=latlon +o_lon_p=0.0 +o_lat_p=90.0 +lon_0=360.0 +to_meter=0.0174532925199433 +no_defs -E -f '%.3f' <<EOF
heredoc> 2 49
heredoc> EOF
2 49	2.000	49.000
```
