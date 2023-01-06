From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shap: fix `pythonImportsCheck` typo
Date: Fri, 06 Jan 2023 14:36:31 +0000
Message-ID: <209318.c1373718064@nixpkgs.nixlore.dev>
In-Reply-To: <209318@nixpkgs.nixlore.dev>
References: <209318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209318#issuecomment-1373718064
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably `export HOME=$(mktemp -d)` in `preCheck`.

```
shap> Check whether the following modules can be imported: shap shap.explainers shap.explainers.other shap.plots shap.plots.colors shap.benchmark shap.maskers shap.utils shap.actions shap.models
shap> Matplotlib created a temporary config/cache directory at /build/matplotlib-k7e_0oft because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
shap> Fontconfig error: Cannot load default config file: No such file: (null)
shap> Fontconfig error: No writable cache directories
shap> Fontconfig error: No writable cache directories
shap> Fontconfig error: No writable cache directories
shap> Fontconfig error: No writable cache directories
shap> pythonImportsCheckPhase completed in 48 seconds
```

Edit: Oh, we already set it to `$TMPDIR` there. Wondering why it would look at `/homeless-shelter` then.
