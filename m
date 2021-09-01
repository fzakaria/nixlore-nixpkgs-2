From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastjet: 3.3.4 -> 3.4.0
Date: Wed, 01 Sep 2021 08:05:44 +0000
Message-ID: <136359.c910042992@nixpkgs.nixlore.dev>
In-Reply-To: <136359@nixpkgs.nixlore.dev>
References: <136359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136359#issuecomment-910042992
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

&nbsp;**Main release, 25 June 2021:&nbsp;fastjet-3.4.0 <http://fastjet.fr/repo/fastjet-3.4.0.tar.gz>**&nbsp;(manual <http://fastjet.fr/repo/fastjet-doc-3.4.0.pdf>,&nbsp;doxygen <http://fastjet.fr/repo/doxygen-3.4.0>,&nbsp;fjcore <http://fastjet.fr/repo/fjcore-3.4.0.tar.gz>).

- New features:

- addition of support for thread safety. It requires a compiler supporting the C++11 standard (or later) and must be explicitly enabled at configure time. There are two options

- the --enable-limited-thread-safety configure option is generally sufficient if each thread is processing entirely distinct events. It should have essentially no speed overhead.
- the --enable-thread-safety configure option is required if you want to be able to read/copy/process a common set of PseudoJets across multiple threads. Depending on the system, our tests have shown speed penalties of up to 10-15%. For further details, see section 10 of the&nbsp;manual <http://fastjet.fr/repo/fastjet-doc-3.4.0-beta.1.pdf>

- The jet area infrastructure has new calls to facilitate reproducible multi-threaded running: AreaDefinition::with_fixed_seed(seed) and GhostedAreaSpec::get_last_seed(seed). See section 10.3.1 of the manual.
- The background estimators have a new interface to facilitate reproducible multi-threaded running: BackgroundEstimatorBase::estimate(...) returns a BackgroundEstimate object, which contains rho, sigma, etc. For details on using it, see sections 8 and 10.3.2 of the manual. The Subtractor class has been updated to use this.&nbsp;

- Improvements to existing features:

- the Python interface now has improved exceptions (a fastjet Error is translated into a FastJetError python exception) and can be more easily be used with projects using FastJet that want to define their own python wrappers. Thanks to Patrick Komiske for the suggestions.
- PxConePlugin now has an optional mode argument for e+e- running (mode=1) instead of pp running (mode=2). Thanks to Stefan Kluth for the suggestion.

- Bug fixes:

- the Fortran interface to e+e- interface now returns jets ordered in decreasing energy rather than decreasing transverse momentum.

- Changes compared to the fastjet-3.4.0-beta.1 release:

- added set_default_stream_and_mutex to Error and LimitedWarnings to help guard against garbled output.
