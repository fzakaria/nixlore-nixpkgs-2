From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Wed, 05 Jan 2022 09:17:01 +0000
Message-ID: <148006.c1005509967@nixpkgs.nixlore.dev>
In-Reply-To: <148006@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#issuecomment-1005509967
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee, yes you're right about those docs. Believe it or not I wasn't aware of them! Thank you for enlightening me, I'll push a commit with some appropriate changes. Same goes for the release notes.

@jerith666 Thank you for taking the time to look at this, and for catching the whitespace/quote mistake.

As for the issue installing the MAT plugin, I believe that's working as intended. (Don't worry the problem is solvable.)

There are a few key points here:

- The `[optional]` part of the `Memory Analyzer (Charts) [optional]` feature is just a part of the name string. Meaning that it's intended to communicate optionality to the user and not to the resolver.
- And in this case the user has elected to install it, and the resolver doesn't see this choice as optional. So if it can't install we get an error.

The behaviour of `buildEclipseUpdateSite` is to try to install *all* features and plugins at the update site, so naturally it tries to install the charts feature too. With the previous system it would have dumped the charts feature and all related plugin jars into the dropins dir and then just quietly failed to load them at runtime. The new system will tell you up-front that there is a problem.

So there are two options, we can either redefine the MAT plugin to only install only the main feature...
```
  mat = plugins.mirrorEclipsePlugins rec {
    pname = "mat";
    version = "1.9.1.201908260659";

    repository = "https://archive.eclipse.org/mat/1.9.1/update-site/";
    installableUnit = "org.eclipse.mat.feature.feature.group";
    hash = "sha256-usnlmTuLA/pAwh1706vwWtrqA4rPc4PGpODTq/aXWbw=";

    meta = with lib; {
      homepage = "https://www.eclipse.org/mat/";
      description = "The Eclipse Memory Analyzer is a fast and feature-rich Java heap analyzer that helps you find memory leaks and reduce memory consumption";
      license = licenses.epl10;
      platforms = platforms.all;
    };
  };
```

or we can give it enough info to find the correct dependencies...
```
  birt = plugins.mirrorEclipsePlugins rec {
    pname = "birt";
    version = "4.7.0.v201706222054";

    repository = "https://download.eclipse.org/releases/2021-12/";
    installableUnits = [
      "org.eclipse.birt.chart.device.extension"
      "org.eclipse.birt.chart.device.swt"
      "org.eclipse.birt.chart.engine.extension"
      "org.eclipse.birt.chart.engine"
      "org.eclipse.birt.core"
      { id = "org.mozilla.javascript"; version = "1.7.5.v201504281450"; }
    ];
    hash = "sha256-Gqcn0CjYMGbh2a4jPlEiEkr1zIWxWos7FW/Ac3QeP84=";
  };

  mat = plugins.mirrorEclipsePlugins rec {
    pname = "mat";
    version = "1.9.1.201908260659";

    repository = "https://archive.eclipse.org/mat/1.9.1/update-site/";
    installableUnits = [
      "org.eclipse.mat.feature.feature.group"
      "org.eclipse.mat.chart.feature.feature.group"
    ];
    hash = "sha256-3Xb61DruYJelI5GRQFCanaJnQu+Xzfw+5WfT+UPmch4=";

    dependencies = [ birt ];

    meta = with lib; {
      homepage = "https://www.eclipse.org/mat/";
      description = "The Eclipse Memory Analyzer is a fast and feature-rich Java heap analyzer that helps you find memory leaks and reduce memory consumption";
      license = licenses.epl10;
      platforms = platforms.all;
    };
  };
```

(For full disclosure, note that I did have to push a few changes to get the second example to work.)
