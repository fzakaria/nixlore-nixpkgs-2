From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Thu, 23 Feb 2023 15:01:15 +0000
Message-ID: <215750.c1441938125@nixpkgs.nixlore.dev>
In-Reply-To: <215750@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#issuecomment-1441938125
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @puppe, is there a way to test if the NLTK data is picked up and used during classification? Did you manually check if this is the case?

I have checked manually. If the data is absent, you get an error like the following in the log when the classification task is started:

```
[2023-02-23 15:57:43,737] [WARNING] [paperless.tasks] Classifier error:
**********************************************************************
  Resource stopwords not found.
  Please use the NLTK Downloader to obtain the resource:

  >>> import nltk
  >>> nltk.download('stopwords')

  For more information see: https://www.nltk.org/data.html

  Attempted to load corpora/stopwords

  Searched in:
    - '/usr/share/nltk_data'
**********************************************************************
```

With my changes, you don‘t get an error and classification works.
