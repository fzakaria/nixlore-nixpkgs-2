From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Tue, 13 Jun 2023 16:43:06 +0000
Message-ID: <234122.c1589669977@nixpkgs.nixlore.dev>
In-Reply-To: <234122@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#issuecomment-1589669977
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me know if I should clarify the commit message. The segmentation fault is what happens when it can’t access the ICU data. That’s odd the sandbox denial is not showing up in your logs.

As for not building when `sandbox = true`, there doesn’t seem to be any fix for that. Qt links against the system CoreFoundation, which may need to access system ICU data. Unfortunately, there’s no way around that.
