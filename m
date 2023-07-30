From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs manual: Python chapter structural problems
Date: Sun, 30 Jul 2023 18:54:36 +0000
Message-ID: <246234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246234
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem

The [Python chapter](https://nixos.org/manual/nixpkgs/unstable/#python) in nixpkgs manual is hard to navigate and use. The Documentation team has agreed to follow the [Diátaxis framework](https://diataxis.fr/) as a methodology to improve our documentation. `Diátaxis` defines what constitutes as [reference](https://diataxis.fr/reference/), [how-to](https://diataxis.fr/how-to-guides/) and [explanation](https://diataxis.fr/explanation/) material.

With this context, it is clear that the Python section mixes all these types of contents and does not stick to a unified style. The next subsection shows the outline in `unstable` (https://github.com/NixOS/nixpkgs/commit/3acb5c4264c490e7714d503c7166a3fde0c51324) with an assessment of the type of documentation that is predominant in a given heading.

## Tagged outline

> Each subsection is tagged with `Reference`, `How-to` and `Explanation` according to the definitions linked earlier in this issue.

- User Guide  `How-to`
> User Guide subsections skipped to save space. They are all predominantly `How-to`

- Reference
  + Interpreters `Reference`
  + Missing Tkinter module standard library `Reference`
  + Attributes on interpreters packages `Reference`
  + Optimizations `How-to`
  + Building packages and applications `Reference`
    * buildPythonPackage function
      - buildPythonPackage parameters
      - overriding Python packages
    * Optional extra dependencies `How-to`
    * buildPythonApplication function
    * toPythonApplication function
    * toPythonModule function
    * python.buildEnv function
      - python.buildEnv arguments 
    * python.withPackages function
    * Setup hooks
  + Development mode
  + Tools `Explanation`
  + Deterministic builds `Explanation`
  + Automatic tests `How-to`
    * Common issues `How-to`

- FAQ
  + How to solve circular dependencies? `How-to`
  + How to override a Python package? `How-to`
  + python setup.py bdist_whell cannot create .whl `How-to`
  + install_data / data_files problems `How-to`
  + Rationale of non-existent global site-packages `Explanation`
  + How to consume Python modules using pip in a virtual environment like I am used to on other Operating Systems? `How-to`
  + How to override a Python package from configuration.nix? `How-to`
  + How to override a Python package using overlays? `How-to`
  + How to override a Python package for all Python versions using extensions? `How-to`
  + How to use Intel’s MKL with numpy and scipy? `How-to`
  + What inputs do setup_requires, install_requires and tests_require map to? `Reference?`

- Contributing `How-to`, guidelines, policy
  + Contributing guidelines

- Package set maintenance `Explanation` and `How-to`
  + Updating packages in bulk `How-to` and guidelines

- CPython Update Schedule `Explanation`, policy

# Proposal

The Python section in the nixpkgs manual should stick to `Reference` content. In order to achieve this goal incrementally, the following course of action is proposed: 

- [x] Move `non-Reference` content out of the `Reference` subsection. https://github.com/NixOS/nixpkgs/pull/247117
- [x] Move `Reference` subsection to the top of the Python chapter. https://github.com/NixOS/nixpkgs/pull/247117

After taking these actions, the Python section will have two clearly distinct content blocks: the reference section, and content that is further from being reference material. These changes should keep content in the current single Markdown file. 

At this point, it should be easier to proceed per individual section:

- [ ] Add content from `Explanation`/`How-to` section that is missing from `Reference`.
- [ ] Find a home for `Explanation`/`How-to` section and move it accordingly.
- [ ] Rinse and repeat until there is only reference material in the Python chapter.

# Related
- https://github.com/NixOS/nixpkgs/issues/240118
- https://github.com/NixOS/nix/issues/7769 (The main problems with the Python chapter are shared across manuals).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246234
