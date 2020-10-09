From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When installing xetex (in TeXLive) the font cache is not initialized properly
Date: Fri, 09 Oct 2020 14:25:35 +0000
Message-ID: <100086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100086
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The TeXLive manual has a nice section on [(Testing the installation)](https://www.tug.org/texlive/doc/texlive-en/texlive-en.html#x1-380003.5). In step 8, the user is instructed to run

 > xetex opentype-info.tex 

The file is part of the package  [xetexfontinfo](http://mirrors.ctan.org/macros/xetex/plain/xetexfontinfo/)

This command fails with the error:

> “Invalid fontname ‘Latin Modern Roman/ICU’…”, 

The same manual covers this error in section [3.4.4.](https://www.tug.org/texlive/doc/texlive-en/texlive-en.html#x1-340003.4.4)
 
It says there:

 ```
To facilitate this, when the xetex package is installed (either at initial installation or later), the necessary conﬁguration ﬁle is created in TEXMFSYSVAR/fonts/conf/texlive-fontconfig.conf.

To set up the TeX Live fonts for system-wide use (assuming you have suitable privileges), proceed as follows:

    Copy the texlive-fontconfig.conf ﬁle to /etc/fonts/conf.d/09-texlive.conf.
    Run fc-cache -fsv.

If you do not have suﬃcient privileges to carry out the steps above, or if you want to make the TeX Live fonts available to only one user, you can do the following:

    Copy the texlive-fontconfig.conf ﬁle to ~/.fonts.conf, where ~ is your home directory.
    Run fc-cache -fv.
```

But even after installing the Full-scheme of TeXLive I was unable to locate the file **texlive-fontconfig.conf** as described in the manual.

Running fc-cache as root or user does not help.

Perhaps this can be fixed for TL2020 #91994

@veprbl 
@TredwellGit 

 Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100086
