From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 0.15.0 -> 0.17.0
Date: Mon, 15 Aug 2022 23:52:52 +0000
Message-ID: <182883.c1215993894@nixpkgs.nixlore.dev>
In-Reply-To: <182883@nixpkgs.nixlore.dev>
References: <182883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182883#issuecomment-1215993894
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle So, I have identified a solution.

As it currently stands, we have libjxl build using our version of libhwy. However, libhwy is also vendored within the libjxl repositories. Thus, upgrading libjxl to 0.7rc (the upcoming release candidate) and disabling that vendoring temporarily resolves the problem. Alternatively, upgrading both libjxl and libhwy to their latest versions (in this case, libjxl 0.7rc and libhwy 1.0.0) also resolves the problem. I can do the update to libhwy and libjxl, assuming Git wants to be friendly. (I attempted to do this but accidentally branched off of another branch by accident so will need to redo it.) I will however need to rename this PR, or I can open another depending on your thoughts.
