From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 20:44:32 +0000
Message-ID: <169279.c1103138750@nixpkgs.nixlore.dev>
In-Reply-To: <169279@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#issuecomment-1103138750
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you mean? Like using cudaPackages_11_3 too liberally?

I mean that in the ideal world all downstream derivations can just consume `cudaPackages` and then we build just one instance of cuda. In practice we had `cudaPackages`, plus whatever `tf` was using, plus a few things with `cudaPackages_10`, each amounting to 4G for runfile-based `cudatoolkit` plus about the same for redist. Now we have to build one more instance:)
