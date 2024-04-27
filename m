From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gephi can't initialize graph window
Date: Sat, 27 Apr 2024 02:02:07 +0000
Message-ID: <202025.c2080317409@nixpkgs.nixlore.dev>
In-Reply-To: <202025@nixpkgs.nixlore.dev>
References: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025#issuecomment-2080317409
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MMesch, I think you're right, it's something environmental.

The commit that was previously working for me and the current version of unstable don't work for me now, although with a slightly different warning to Alizter. I see same behaviour as akamaus on the earlier commit, and a blank graph area with the latest unstable.

Outputs:
Previously working for me (https://github.com/NixOS/nixpkgs/commit/ae5b53747bc06f479f1cf8164c7cadb1ee291d92):
```
/nix/store/ri1mxak4lk2k3l6zyb228ck354awlv2z-gephi-0.9.6
Detected KDE; adding awt.useSystemAAFontSettings=on
WARNING: A terminally deprecated method in java.lang.System has been called
WARNING: System::setSecurityManager has been called by org.netbeans.TopSecurityManager (file:/nix/store/ri1mxak4lk2k3l6zyb228ck354awlv2z-gephi-0.9.6/platform/lib/boot.jar)
WARNING: Please consider reporting this to the maintainers of org.netbeans.TopSecurityManager
WARNING: System::setSecurityManager will be removed in a future release

```

Latest unstable (fb96cbf93f08):
```
/nix/store/g06l7i9kl06aw8kf042478psvi49rmvq-gephi-0.10.1
Detected KDE; adding awt.useSystemAAFontSettings=on
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by org.netbeans.core.windows.view.ui.MainWindow (jar:file:/home/gy/src/nixpkgs/result/platform/modules/org-netbeans-core-windows.jar!/) to field sun.awt.X11.XToolkit.awtAppClassName
WARNING: Please consider reporting this to the maintainers of org.netbeans.core.windows.view.ui.MainWindow
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release
```
