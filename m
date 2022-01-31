From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: 0.8.0 -> 0.9.0
Date: Mon, 31 Jan 2022 17:57:47 +0000
Message-ID: <149317.c1026052161@nixpkgs.nixlore.dev>
In-Reply-To: <149317@nixpkgs.nixlore.dev>
References: <149317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149317#issuecomment-1026052161
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for sitting on this.

Change itself LGTM!

The breaking change mentioned in release notes is somewhat concerning, but our only user in-tree is libfido2 (which in turn reaches many other places) which actually moved to 0.9.0: https://github.com/Yubico/libfido2/commit/8a7f92cb1deaa61bda94489b1ae06685940e3c96 in 1.10-- I'll submit a PR for that shortly.

https://repology.org/project/libcbor/information currently reports 11 on 0.9.0, 16 on 0.8.0, and scattering elsewhere (perhaps notably 0.5 seems popular among more conservative distributions).
( https://repology.org/project/libcbor/versions for listing and which distribution has which).

Once we're using the libfido2 (1.10) that moved to 0.9.0 this should probably be merged (quickly/together to avoid rebuild churn via libfido2).

Thank you very much for your testing and report @risicle! :)
