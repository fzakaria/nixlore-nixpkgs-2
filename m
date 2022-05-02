From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (attempt to debug libarchive tests on ofborg)
Date: Mon, 02 May 2022 10:25:46 +0000
Message-ID: <171016.c1114703148@nixpkgs.nixlore.dev>
In-Reply-To: <171016@nixpkgs.nixlore.dev>
References: <171016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171016#issuecomment-1114703148
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurs to me that these are likely both file-access-time related failures, and are probably quite vulnerable to systems which e.g. have anti-virus or other background services which scan newly-created files, thus altering their `atime`. Should probably just disable them on darwin.
