From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Tue, 23 Mar 2021 10:42:09 +0000
Message-ID: <116549.rc599454785@nixpkgs.nixlore.dev>
In-Reply-To: <116549.patch.1ba208004689@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev> <116549.patch.1ba208004689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#discussion_r599454785
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch b/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
> @@ -0,0 +1,57 @@
> [...]
> ++
> ++    // Use a copy of the const string
> ++    QString executablePath(in_executablePath);
> ++
> ++    // While the parts needed are present, "unwrap" one layer of wrapper names.
> ++    while (executablePath.endsWith("-wrapped") && executablePath[executablePath.lastIndexOf("/")+1] == QChar('.')) {
> ++        // Approximately equivalent to s/-wrapped$//
> ++        executablePath.replace(executablePath.lastIndexOf("-wrapped"), 8, QString(""));

```suggestion
+        executablePath.remove(executablePath.lastIndexOf("-wrapped"), 8);
```

I guess, based on the condition of the `while` loop, we could also use `length() - 8` instead of `lastIndexOf()`.
