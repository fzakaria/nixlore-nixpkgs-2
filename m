From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update http3 libraries
Date: Fri, 08 Apr 2022 12:48:07 +0000
Message-ID: <167656.c1092824189@nixpkgs.nixlore.dev>
In-Reply-To: <167656@nixpkgs.nixlore.dev>
References: <167656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167656#issuecomment-1092824189
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 working with this patch:
```diff
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index c032ba61c12..700111e1eaf 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -107,10 +107,8 @@ stdenv.mkDerivation rec {
   configureFlags = [
       # Build without manual
       "--disable-manual"
-      # Disable default CA bundle, use NIX_SSL_CERT_FILE or fallback
-      # to nss-cacert from the default profile.
-      "--without-ca-bundle"
-      "--without-ca-path"
+      "--with-ca-bundle=/etc/ssl/certs/ca-bundle.crt"
+      "--with-ca-path=/etc/ssl/certs"
       (lib.enableFeature c-aresSupport "ares")
       (lib.enableFeature ldapSupport "ldap")
       (lib.enableFeature ldapSupport "ldaps")
```
```
./result-bin/bin/curl --http3 -v https://cloudflare.com
*   Trying 2606:4700::6810:84e5:443...
* Connect socket 5 over QUIC to 2606:4700::6810:84e5:443
*  CAfile: /etc/ssl/certs/ca-bundle.crt
*  CApath: /etc/ssl/certs
*   Trying 104.16.132.229:443...
* Connect socket 6 over QUIC to 104.16.132.229:443
*  CAfile: /etc/ssl/certs/ca-bundle.crt
*  CApath: /etc/ssl/certs
*  subjectAltName: host "cloudflare.com" matched cert's "cloudflare.com"
* Verified certificate just fine
* Connected to cloudflare.com () port 443 (#0)
* h2h3 [:method: GET]
* h2h3 [:path: /]
* h2h3 [:scheme: https]
* h2h3 [:authority: cloudflare.com]
* h2h3 [user-agent: curl/7.82.0]
* h2h3 [accept: */*]
* Using HTTP/3 Stream ID: 0 (easy handle 0x6c933f8c3800)
> GET / HTTP/3
> Host: cloudflare.com
> user-agent: curl/7.82.0
> accept: */*
>
* ngh3_stream_recv returns 0 bytes and EAGAIN
< HTTP/3 301
< date: Fri, 08 Apr 2022 12:45:19 GMT
< location: https://www.cloudflare.com/
< cache-control: max-age=3600
< expires: Fri, 08 Apr 2022 13:45:19 GMT
< expect-ct: max-age=604800, report-uri="https://report-uri.cloudflare.com/cdn-cgi/beacon/expect-ct"
< set-cookie: __cf_bm=41PHusNC7WfWolNVRQDAGyTS9yS4Y9VGYF1SikeP7B0-1649421919-0-AZdQqfjzJoLBz/vbv4BHcgixCea2xM+0Yf7isZPk+Z89ZEWq2FCZ/z/ld96uh7N4yRw9NofjWvH7U2iKrXydYfU=; path=/; expires=Fri, 08-Apr-22 13:15:19 GMT; domain=.cloudflare.com; HttpOnly; Secure; SameSite=None
< report-to: {"endpoints":[{"url":"https:\/\/a.nel.cloudflare.com\/report\/v3?s=cW6nfC%2BnYOMsOU2K29%2BbfjZZy6I21PN1jR9%2BbakzKWbsFCiFTEptRt65SW2jaoRpNj06nd7UpUwNkmQlUuGQrz6iSSxS0u9lB%2FEe0dGx0T%2FPOZL6X0fQ3Gn%2FBgciZEyHhqNLVijBLaHxz1ie"}],"group":"cf-nel","max_age":604800}
< nel: {"success_fraction":0,"report_to":"cf-nel","max_age":604800}
< strict-transport-security: max-age=15780000; includeSubDomains
< server: cloudflare
< cf-ray: 6f8b19743af59906-ARN
< alt-svc: h3=":443"; ma=86400, h3-29=":443"; ma=86400
<
* Connection #0 to host cloudflare.com left intact
```
