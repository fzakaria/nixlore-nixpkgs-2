From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wandb: 0.15.5 -> 0.15.9; remove broken tensorflow from nativeCheckInputs
Date: Fri, 08 Sep 2023 07:23:21 +0000
Message-ID: <252976.c1711200868@nixpkgs.nixlore.dev>
In-Reply-To: <252976@nixpkgs.nixlore.dev>
References: <252976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252976#issuecomment-1711200868
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252976` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- tts
- tts.dist

  4 packages failed to build:

- python310Packages.textnets
- python310Packages.textnets.dist
- python311Packages.textnets
- python311Packages.textnets.dist

  46 packages built:

- openai-full
- openai-full.dist
- pentestgpt
- pentestgpt.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.gradio
- python310Packages.gradio.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.wandb
- python310Packages.wandb.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.wandb
- python311Packages.wandb.dist

The failure of textnets seems to be caused by pandas and unrelated to the wandb.

Error log of textnets
```
textnets/corpus.py:417: in tokenized
    return _tf_idf(tt, sublinear)
textnets/corpus.py:654: in _tf_idf
    tt["term_weight"] = tt["tf"] * tt["idf"]
/nix/store/qs4wh7z43kxvjwmjhfhbxsv9jplny4m6-python3.11-pandas-2.0.3/lib/python3.11/site-packages/pandas/core/frame.py:3761: in __getitem__
    indexer = self.columns.get_loc(key)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Index(['term', 'n', 'tf', 'count'], dtype='object'), key = 'idf'

    def get_loc(self, key):
        """
        Get integer location, slice or boolean mask for requested label.

        Parameters
        ----------
        key : label

        Returns
        -------
        int if unique index, slice if monotonic index, else mask

        Examples
        --------
        >>> unique_index = pd.Index(list('abc'))
        >>> unique_index.get_loc('b')
        1

        >>> monotonic_index = pd.Index(list('abbc'))
        >>> monotonic_index.get_loc('b')
        slice(1, 3, None)

        >>> non_monotonic_index = pd.Index(list('abcb'))
        >>> non_monotonic_index.get_loc('b')
        array([False,  True, False,  True])
        """
        casted_key = self._maybe_cast_indexer(key)
        try:
            return self._engine.get_loc(casted_key)
        except KeyError as err:
>           raise KeyError(key) from err
E           KeyError: 'idf'

/nix/store/qs4wh7z43kxvjwmjhfhbxsv9jplny4m6-python3.11-pandas-2.0.3/lib/python3.11/site-packages/pandas/core/indexes/base.py:3655: KeyError
```
