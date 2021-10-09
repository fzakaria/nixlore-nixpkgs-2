From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.14.0 -> 5.0.2
Date: Sat, 09 Oct 2021 01:53:41 +0000
Message-ID: <140693.c939203504@nixpkgs.nixlore.dev>
In-Reply-To: <140693@nixpkgs.nixlore.dev>
References: <140693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140693#issuecomment-939203504
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/result/bin/qtcreator
Warning: No themes found in installation:  "/share/qtcreator/themes"
[1]    195462 segmentation fault (core dumped)  ./result/bin/qtcreator
```
relevant code
```
    for (const QFileInfo &themeFile : QDir(":/themes/", "*.creatortheme").entryInfoList()) {
        QSettings settings(themeFile.absoluteFilePath(), QSettings::IniFormat);
        addItem(settings.value("ThemeName").toString(), themeFile.absoluteFilePath());
    }
```

not sure if the warning is related to the segfault
