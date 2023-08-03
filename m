From: "darkone23" <darkone23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metabase: Problem reading font data (can't send emails from dashboard)
Date: Thu, 03 Aug 2023 22:05:34 +0000
Message-ID: <215562.c1664701858@nixpkgs.nixlore.dev>
In-Reply-To: <215562@nixpkgs.nixlore.dev>
References: <215562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215562#issuecomment-1664701858
X-GitHub-Login: darkone23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got this issue when trying to export an excel spreadsheet from a metabase installed on nixOS:

```json
{
  "via": [
    {
      "type": "java.lang.UnsatisfiedLinkError",
      "message": "no fontmanager in java.library.path: [.]",
      "at": [
        "java.lang.ClassLoader",
        "loadLibrary",
        "ClassLoader.java",
        2673
      ]
    }
  ],
  ...
  "cause": "no fontmanager in java.library.path: [.]",
  "_status": 500
}
```

Maybe the metabase service needs to enable the fontmanager service?

cc @mmahut @schneefux @thoughtpolice
