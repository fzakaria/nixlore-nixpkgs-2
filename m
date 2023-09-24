From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman doesn't launch after login
Date: Sun, 24 Sep 2023 18:35:45 +0000
Message-ID: <254325.c1732640097@nixpkgs.nixlore.dev>
In-Reply-To: <254325@nixpkgs.nixlore.dev>
References: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325#issuecomment-1732640097
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GetPsyched A couple of updates.

I was 100% able to reproduce, now. I _must_ have had `openssl` on my path, before, unwittingly. I'm not sure how that happened but it's the only thing that can explain how my `.crt` files were generated successfully. Regarding which version of `openssl` to use. In this case it probably shouldn't matter - it looks like `postman` is just sub-processing an `openssl` executable to create some x509 certs:
```
write(40, "1695580078752 main error \"Error "..., 3901695580078752 main error "Error
 encountered while creating root CA",{"name":"Error","message":"Could not find opens
sl on your system on this path: openssl","stack":"Error: Could not find openssl on y
our system on this path: openssl\n    at /nix/store/143nq41cj1w2x971ypvapalc42aazg2z
-postman-10.15.0/share/postman/resources/app/node_modules/@postman/pem/webpack:/pem/
lib/openssl.js:257:1"}
) = 390
mprotect(0x556520104000, 241664, PROT_READ|PROT_WRITE|PROT_EXEC) = 0
madvise(0x206014a8000, 32768, MADV_DONTNEED) = 0
mprotect(0x556520104000, 241664, PROT_READ|PROT_EXEC) = 0
write(40, "1695580078752 main error \"Error "..., 4011695580078752 main error "Error
 generating rootCA certificate for HTTPS proxy",{"name":"Error","message":"Could not
 find openssl on your system on this path: openssl","stack":"Error: Could not find o
penssl on your system on this path: openssl\n    at /nix/store/143nq41cj1w2x971ypvap
alc42aazg2z-postman-10.15.0/share/postman/resources/app/node_modules/@postman/pem/we
bpack:/pem/lib/openssl.js:257:1"}
) = 401
mprotect(0x206014e4000, 16384, PROT_READ|PROT_WRITE) = 0
mprotect(0x556520104000, 241664, PROT_READ|PROT_WRITE|PROT_EXEC) = 0
mprotect(0x556520104000, 241664, PROT_READ|PROT_EXEC) = 0
madvise(0x20601468000, 16384, MADV_DONTNEED) = 0
madvise(0x20601488000, 32768, MADV_DONTNEED) = 0
madvise(0x20601468000, 16384, MADV_DONTNEED) = 0
write(42, "(node:28985) UnhandledPromiseRej"..., 344(node:28985) UnhandledPromiseRej
ectionWarning: Error: Could not find openssl on your system on this path: openssl
    at /nix/store/143nq41cj1w2x971ypvapalc42aazg2z-postman-10.15.0/share/postman/res
ources/app/node_modules/@postman/pem/webpack:/pem/lib/openssl.js:257:1
(Use `postman --trace-warnings ...` to show where the warning was created)
) = 344
mprotect(0x556520104000, 241664, PROT_READ|PROT_WRITE|PROT_EXEC) = 0
mprotect(0x556520104000, 241664, PROT_READ|PROT_EXEC) = 0
write(42, "(node:28985) UnhandledPromiseRej"..., 429(node:28985) UnhandledPromiseRej
ectionWarning: Unhandled promise rejection. This error originated either by throwing
 inside of an async function without a catch block, or by rejecting a promise which 
was not handled with .catch(). To terminate the node process on unhandled promise re
jection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/ap
i/cli.html#cli_unhandled_rejections_mode). (rejection id: 3)
) = 429
```
Eventually, `postman` will upgrade to `openssl3`, I'm sure, but we can do it now and make a note in the derivation that it's possible that using `openssl3` instead of `openssl1.1` may introduce some incompatibility in the future. I'd rather not have users need to enable insecure packages (even though `postman` itself is almost an insecure package).

Regarding a recommendation for another package to use: I was tracking `postwoman` a couple of years ago but I think they rebranded to `hoppscotch`. But, yeah, it doesn't look like it's landed in `nixpkgs`, yet. So, I don't have any recommendations, now.
