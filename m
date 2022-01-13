From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkcut: crashes on startup
Date: Thu, 13 Jan 2022 20:15:59 +0000
Message-ID: <154266.c1012482531@nixpkgs.nixlore.dev>
In-Reply-To: <154266@nixpkgs.nixlore.dev>
References: <154266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154266#issuecomment-1012482531
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was due to a mismatch between enaml and atom: enaml 0.13 calls the Value init method in atom 0.6.0 with 3 parameters (counting `self`). However, the parameters changed in atom 0.7.0, so this likely broke with 8f48296bd47c664a161edb3aeb56167def61342a (verified it indeed broke somewhere between 2a295f42c84df1a413295e580945d7c334c9b6b0 and 9fcf9be974fd979631f60a6d603ae77f4c220679).

In enaml 0.14 the invocation is fixed to match what atom 0.7.0 expects, so I PR'ed  #154930
