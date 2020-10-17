From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.57 -> 3.59
Date: Sat, 17 Oct 2020 18:03:34 +0000
Message-ID: <100765.c711058339@nixpkgs.nixlore.dev>
In-Reply-To: <100765@nixpkgs.nixlore.dev>
References: <100765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100765#issuecomment-711058339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But current FF won't compile against it (for me, tried atop nixpkgs master):
```
/build/firefox-81.0.2/security/ct/CTLogVerifier.cpp:41:10: error: 'mozilla::ct::Result mozilla::ct::SignaturePa
   41 |   Result CheckRevocation(EndEntityOrCA, const CertID&, Time, Time, Duration,
      |          ^~~~~~~~~~~~~~~
In file included from /nix/store/420c27i4d1lvvmqw0wr619mydlwacdmi-nss-3.58-dev/include/nss/mozpkix/pkixder.h:41
                 from /build/firefox-81.0.2/security/ct/BTVerifier.h:13,
                 from /build/firefox-81.0.2/security/ct/BTVerifier.cpp:7,
                 from Unified_cpp_security_ct0.cpp:2:
/nix/store/420c27i4d1lvvmqw0wr619mydlwacdmi-nss-3.58-dev/include/nss/mozpkix/pkixtypes.h:279:18: warning: 'virt
  279 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^~~~~~~~~~~~~~~
In file included from Unified_cpp_security_ct0.cpp:29:
/build/firefox-81.0.2/security/ct/CTLogVerifier.cpp:41:10: warning:   by 'mozilla::ct::Result mozilla::ct::Sign
   41 |   Result CheckRevocation(EndEntityOrCA, const CertID&, Time, Time, Duration,
      |          ^~~~~~~~~~~~~~~
```
