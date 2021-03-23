From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Tue, 23 Mar 2021 10:42:36 +0000
Message-ID: <116549.rc599455102@nixpkgs.nixlore.dev>
In-Reply-To: <116549.patch.1ba208004689@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev> <116549.patch.1ba208004689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#discussion_r599455102
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch b/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
> @@ -0,0 +1,57 @@
> [...]
> ++    QString executablePath(in_executablePath);
> ++
> ++    // While the parts needed are present, "unwrap" one layer of wrapper names.
> ++    while (executablePath.endsWith("-wrapped") && executablePath[executablePath.lastIndexOf("/")+1] == QChar('.')) {
> ++        // Approximately equivalent to s/-wrapped$//
> ++        executablePath.replace(executablePath.lastIndexOf("-wrapped"), 8, QString(""));
> ++        // Approximately equivalent to s;/\.;/;
> ++        executablePath.replace(executablePath.lastIndexOf("/")+1, 1, QString(""));

```suggestion
+        executablePath.remove(executablePath.lastIndexOf("/")+1, 1);
```
