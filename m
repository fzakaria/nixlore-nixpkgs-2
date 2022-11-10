From: "sloan-dog" <sloan-dog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consistently seeing SSL errors across nix commands for multi-user install on MacOS
Date: Thu, 10 Nov 2022 23:52:27 +0000
Message-ID: <200450.c1311052652@nixpkgs.nixlore.dev>
In-Reply-To: <200450@nixpkgs.nixlore.dev>
References: <200450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200450#issuecomment-1311052652
X-GitHub-Login: sloan-dog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 That didn't work in my case. 

Want to document a solution that seems to have at least partially worked for anyone using Netskope client 94.1.1.960. Netskope doesn't quite man-in-the-middle as it turns out, or at least the ca cert it uses is signed by my organization. 

What allowed me to install cleanly, and download nixpkgs is that I installed OpenSSL using homebrew. This keg of OpenSSL automatically generates a certificate bundle by extracting certificates from the system keychain on Mac OSX. My guess was that NixOS installs OpenSSL on its own, but if its already present, uses that and the cert bundle it points to. Turns out that is at least partially true. However, it does that, that allowed me to cleanly install. Some commands still have problems...but this is the closest I've gotten. 

Would love some help doing further debugging, or some explanation of how nix interacts with SSL on macOS. Any log locations would be helpful. 

EDIT: Doing the above only appears to have facilitated installing. I still run into errors when trying to install packages.
