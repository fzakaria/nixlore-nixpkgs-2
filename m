From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: add patches for CVE-2022-39269 & CVE-2022-39244
Date: Tue, 25 Oct 2022 21:11:57 +0000
Message-ID: <197782.c1291149285@nixpkgs.nixlore.dev>
In-Reply-To: <197782@nixpkgs.nixlore.dev>
References: <197782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197782#issuecomment-1291149285
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui the addition of these patches breaks jami's custom version of pjsip. The build can be fixed by not including `old.patches` when building the custom version, **but** if we did that we would have to mark jami with `knownVulnerabilities`. It looks like jami upstream don't appear to be on top of this, with their `master` version still shipping 2.12.0, which has additional vulnerabilties.
