From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kpmcore: 22.08.0 -> 22.12.0
Date: Sun, 18 Sep 2022 03:21:13 +0000
Message-ID: <190893.c1250182498@nixpkgs.nixlore.dev>
In-Reply-To: <190893@nixpkgs.nixlore.dev>
References: <190893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190893#issuecomment-1250182498
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some digging, seems like the issue with kpmcore is stemming from this commit: https://invent.kde.org/system/kpmcore/-/commit/6b260fa84e75944fd15c3fff1a77723086af2038
Pretty much since everything is in `/nix/store`, and it expects `/` or `/usr`, it's rejecting calls.
Adding the following to the patch phase would fix it, but not sure if disabling the prefix check all together is the best. Maybe patching it to check `/nix/store` would be a better solution?
```
    substituteInPlace src/backend/corebackend.cpp \
      --replace /usr/share/polkit-1/actions/org.kde.kpmcore.externalcommand.policy $out/share/polkit-1/actions/org.kde.kpmcore.externalcommand.policy    
    substituteInPlace src/util/externalcommandhelper.cpp \
      --replace "(trustedPrefixes.find(prefix.path()) == trustedPrefixes.end())" "(false)"
```
Edit: perhaps something like this would be better:
```
    substituteInPlace src/backend/corebackend.cpp \
      --replace /usr/share/polkit-1/actions/org.kde.kpmcore.externalcommand.policy $out/share/polkit-1/actions/org.kde.kpmcore.externalcommand.policy    
    substituteInPlace src/util/externalcommandhelper.cpp \
      --replace "(trustedPrefixes.find(prefix.path()) == trustedPrefixes.end())" "(!prefix.path().startsWith(QStringLiteral(\"/nix/store\")) && !prefix.path().startsWith(QStringLiteral(\"/run/current-system/sw\")))"
```
