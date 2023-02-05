From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.10.2 -> 1.11.3
Date: Sun, 05 Feb 2023 19:41:22 +0000
Message-ID: <209591.c1418247650@nixpkgs.nixlore.dev>
In-Reply-To: <209591@nixpkgs.nixlore.dev>
References: <209591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209591#issuecomment-1418247650
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a configuration for the data

@ambroisie Yes, paperless (more specifically nltk) requires various datasets to be present. Normally they would be fetched at runtime, but they can also be fetched beforehand as shown in #208261:

Code example
```nix
{ pkgs, config, lib, ...}:

{
services.paperless = let
  nltkDatasets = {
    # Raw data is licensed in most parts as BSD-3 clause with one CC-BY-SA 3 dataset
    # BSD-3: https://github.com/snowballstem/snowball-data/commit/0fe3da19bb818461548f4780815ab323fea606bb
    # CC-BY-SA dataset addition: https://github.com/snowballstem/snowball-data/commit/35999218ecdd19c82fc87f791179d00657007814
    "stemmers/snowball_data" = pkgs.fetchzip { # Roughly 35M in closure size
      pname = "snowball_data";
      version = "2015-02-10";
      url = "https://raw.githubusercontent.com/nltk/nltk_data/ebd75b7b05637d6b70828a15fc458fd9e76a70d0/packages/stemmers/snowball_data.zip";
      hash = "sha256-CjMftTNwAQksVzIom0M7nlAroD5w8Fk64blBNSgZX5k=";
      meta.license = with lib.licenses; [ bsd3 cc-by-nc-sa-30 ];
    };
    # License unclear. Some parts seem to (in part?) originate from https://pypi.org/project/stop-words/
    "corpora/stopwords" = pkgs.fetchzip { # Roughly 85K in final closure size
      pname = "stopwords";
      version = "2016-08-20";
      url = "https://raw.githubusercontent.com/nltk/nltk_data/7d5849ea69b31fe13f03903756835fa2f867a187/packages/corpora/stopwords.zip";
      hash = "sha256-zQf9RnK0yWI1bIEjNEm2hmGubHGeDQN0supIBQGww6c= ";
    };
    # Unable to spot a license for this
    "tokenizers/punkt" = pkgs.fetchzip { # Roughly 35M in closure size
      pname = "punkt";
      version = "2022-07-14";
      url = "https://raw.githubusercontent.com/nltk/nltk_data/1d3c34b4cfd6059986bf4bc604e5929335ab92ff/packages/tokenizers/punkt.zip";
      hash = "sha256-SKZu26K17qMUg7iCFZey0GTECUZ+sTTrF/pqeEgJCos=";
    };
  };
in {
    enable = true;
    # ...
    extraConfig.PAPERLESS_NLTK_DIR = pkgs.linkFarm "nltk_data" nltkDatasets;
    # ...
};
}
```
> as well as a timer to trigger the training

No, classifier training is handles automatically as part of paperlesses task queue (The classifier runs once every hour).

On one of my instances I'm running with everything enable for the classifier. However, training does not succeed instance, as discussed here: https://github.com/paperless-ngx/paperless-ngx/discussions/2373. Since I don't have that much spare time and energy right now, I have not dug further into this.
