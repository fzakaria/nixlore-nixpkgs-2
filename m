From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Sun, 05 Jul 2020 21:47:58 +0000
Message-ID: <91746.c653943216@nixpkgs.nixlore.dev>
In-Reply-To: <91746@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#issuecomment-653943216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors seem to be about some changes in C++ class inheritance:
```
In file included from /build/firefox-68.10.0/security/apps/AppSignatureVerification.cpp:11,
                 from /build/firefox-68.10.0/obj-x86_64-pc-linux-gnu/security/apps/Unified_cpp_security_apps0.c
/build/firefox-68.10.0/security/certverifier/NSSCertDBTrustDomain.h:191:18: error: 'virtual mozilla::psm::NSSCe
  191 |   virtual Result CheckRevocation(
      |                  ^~~~~~~~~~~~~~~
In file included from /build/firefox-68.10.0/security/apps/AppTrustDomain.h:10,
                 from /build/firefox-68.10.0/security/apps/AppSignatureVerification.cpp:9,
                 from /build/firefox-68.10.0/obj-x86_64-pc-linux-gnu/security/apps/Unified_cpp_security_apps0.c
/nix/store/d1z0ywdpfygvsbi35ngyc47fz5ddzc1d-nss-3.54-dev/include/nss/mozpkix/pkixtypes.h:279:18: warning: 'virt
  279 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^~~~~~~~~~~~~~~
In file included from /build/firefox-68.10.0/security/apps/AppSignatureVerification.cpp:11,
                 from /build/firefox-68.10.0/obj-x86_64-pc-linux-gnu/security/apps/Unified_cpp_security_apps0.c
/build/firefox-68.10.0/security/certverifier/NSSCertDBTrustDomain.h:191:18: warning:   by 'virtual mozilla::psm
  191 |   virtual Result CheckRevocation(
      |                  ^~~~~~~~~~~~~~~
In file included from /build/firefox-68.10.0/obj-x86_64-pc-linux-gnu/security/apps/Unified_cpp_security_apps0.c
/build/firefox-68.10.0/security/apps/AppSignatureVerification.cpp: In function 'nsresult {anonymous}::VerifyCer
/build/firefox-68.10.0/security/apps/AppSignatureVerification.cpp:628:18: error: cannot declare variable 'trust
  628 |   AppTrustDomain trustDomain(builtChain, nullptr);
      |                  ^~~~~~~~~~~
```
