From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 12:57:46 +0000
Message-ID: <108262.c753613241@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753613241
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, and thank you for all the help so far! I'm willing to give as much information as required to help fix this issue.

Just so we are on the same page, I am deploying nextcloud on my server through nixops. To answer your questions:

1. Yes, that is all that I have in my nextcloud configuration, no overlays.
2. Both the SHA hashes match with yours:
   ```
    # nix-store -q --hash /nix/store/6g0pahbisdd1jg26y5ixm3ywc04qrx4w-php-with-extensions-7.3.24
    sha256:0kzkziw9xca7a03libnai2m766y167bh61s6dmmassbjyvx533m0

    # nix-store -q --hash $(dirname $(dirname $(readlink -f /nix/store/6g0pahbisdd1jg26y5ixm3ywc04qrx4w-php-with-extensions-7.3.24/bin/.php-wrapped)))
    sha256:04hc8xmn0b267a3h062dg4w9af3fx488644ndx2jbvr8g2zn221k
    ```
3. The output is too long, and it _does_ fail in the end: https://del.dog/urrofobuph.txt
4. I haven't set up anything that uses php other than nextcloud, and there is no extra configuration other than the one I stated in the OP.

Let me know if there's any other information I could provide. Thanks!
