From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: future dxvk `setup_dxvk.sh` script removal
Date: Wed, 25 Jan 2023 21:48:20 +0000
Message-ID: <202865.c1404269833@nixpkgs.nixlore.dev>
In-Reply-To: <202865@nixpkgs.nixlore.dev>
References: <202865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202865#issuecomment-1404269833
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One approach I’m considering is splitting dxvk into dxvk_1_10 (for Darwin and hardware no longer supported by 2.0) and dxvk_2_x (or just dxvk_2, not sure). The plain DXVK derivation could continue to provide the script (most likely copied from before upstream removed it) while the versioned ones would be built for the native platform only (Linux and Windows).

Well, I guess if it builds on Darwin, I can set the platform to `unix` then mark it broken on Darwin. I doubt DXVK 2.0 will work on Darwin any time soon. There are a number of extensions DXVK needs that aren’t implemented yet in MoltenVK, and since DXVK is always adding and using new ones, it’s a moving target.
