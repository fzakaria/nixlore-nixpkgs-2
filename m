From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Mon, 14 Dec 2020 01:05:02 +0000
Message-ID: <103121.c744107166@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-744107166
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so there's a known issue where if your local resolver is used in your resolv.conf then the acme module may fail on a rebuild because it starts before your DNS server. I get the same error (or a similar one) on my system which runs Bind. The fix theoretically involves some sort of generalised ability for the ACME module to wait for a local DNS server to come online, and we haven't figured that out yet ;) but it will be done soon. I'll open a real ticket for it now.
