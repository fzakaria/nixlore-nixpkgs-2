From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable Microsoft python language server on Darwin
Date: Fri, 29 May 2020 01:55:51 +0000
Message-ID: <89139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89139
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
In https://github.com/NixOS/nixpkgs/pull/85930, Darwin support was not included because of the lack of dotnet core support. As of https://github.com/NixOS/nixpkgs/pull/88750, that is now addressed and unavailable in unstable.

I managed to get python-language-server built by substituting the dependencies for osx-64 and disabling the post fixup phase of the derivation.
```
  postFixup = ''
    patchelf --set-rpath ${icu}/lib $out/lib/System.Globalization.Native.so
    patchelf --set-rpath ${openssl.out}/lib $out/lib/System.Security.Cryptography.Native.OpenSsl.so
  '';
```

Which patch libraries distributed as  dylib's under darwin. @thomasjm I know you had tested this on macOS, so I'm not sure if you already had the correct patch enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89139
