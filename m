From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sun, 09 Apr 2023 09:56:04 +0000
Message-ID: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing a new builder for PHP Composer-Based Applications

Ensuring reproducibility and stability of outputs is required even when using an external dependency manager (Composer). As such, we've explored several possible solutions.

1. The first attempt of this PR was using a [Fixed Output Derivation](https://bmcgee.ie/posts/2023/02/nix-what-are-fixed-output-derivations-and-why-use-them/) strategy, using the Composer cache. Although this solution rectified numerous issues, it was not entirely secure, as it was heavily dependent on Composer. If Composer implemented even a minor structural alteration in the cache structure, it could break all derivations based on this builder. As a result, we concluded that this solution wasn't ideal.

2. Our second attempt involved the use of [fossar/composition-c4](https://github.com/fossar/composition-c4). This project reads the `composer.lock` file and constructs a local Composer repository, which is then used to install the dependencies. However, as Import From Derivation (IFD) is not permitted in `nixpkgs`, this approach didn't serve as a feasible solution. Moreover, `path` type repositories are currently unsupported, adding another roadblock.

3. A proof-of-concept led to the creation of our last and final attempt; a custom Composer plugin, [`drupol/composer-local-repo-plugin`](https://github.com/drupol/composer-local-repo-plugin/) providing a new command. It mirrors the functionalities of `fossar/composition-c4` and is written in PHP. It relies entirely on Composer to create a local Composer repository, thus emerging as a solid solution.

Although this plugin is currently hosted under [my own name](https://github.com/drupol/composer-local-repo-plugin/), there is a consideration to host it elsewhere, a decision yet to be made.

## Overcoming Challenges

A major challenge encountered while creating local Composer repositories was that Composer reads the `composer.lock` file and downloads all the packages, including any `dev` dependencies. We had no way of discerning whether a dependency was required from the `require` or `require-dev` section. 
For instance, dependencies like `phpstan/phpstan` took roughly 10 minutes (1.3Gb) to download, as the plugin uses `git` to create the local Composer repository. As a result, the creation of a derivation was time-consuming and not particularly environmentally friendly.

I was running out of ideas and patience. I abandoned the PR for a while and at some point, during a hot shower, I had the idea to nuke the `require` section from `composer.json` and `packages-dev` from `composer.lock` (using `jq`). Although it substantially modifies the source files (in the derivation only) which is something we aim to minimize but in the end turned out to be a fix for many issues. 

As a result, this is now implemented in this PR. Essentially, this new builder will never download any development dependency from any PHP project, which, upon reflection, makes perfect sense. Derivations built with this new wrapper are smaller and we only download what we need to run the application, nothing else.

25 May 2023

Yesterday evening while "half-watching" the TV, I have discovered an improved method for creating a local composer repository utilizing the Composer API only, the `composer install` step is not required anymore (_special thanks to @seldaek for his assistance!_). The plugin greatly simplifies the process of deciding whether or not to download dev dependencies, making it both easier and safer. Additionally, we've eliminated the need to manually modify the `composer.lock` and `composer.json` files with `jq`, streamlining the process further.

Here's a diagram overview on how the new builder is working

![Nix PHP builder](https://planttext.com/api/plantuml/png/dLN9Sjim3BtpAp3DhPbaukNaGoVRDEuqRJMQQUyqXTY8A58bASVw-qABjTHEuZONnG3U0_00GTS-I1UAJ0iHA6Y4xxI3Q1d1RK4wGIUKp0DP0q-qBXp2P05B-m8KuCMwr8iDoYegiXhkKMj9wAH0axHs8OjWJP6j-7-Vaicbanb4d98KvTA4I2O9cJLChmR-MxixQlUXv0fzSAJgaWSU_5sWKVWDlPThlD6qDk1elGb2gc0T5xU5CrqP7XoY4M9bT_1XLJLveMoMMu_k8dVs6LMuDBJx06UFJRGiHTxN2pK4f8Ve2iv-E6dMEFBloRuOLbRhEsiQvPRMfZLiSWgiLh-3J4_Aj46LTf3PAP3sqO7c7OWd2ApGSPaSyfDOrNAerAqkyBXIyTjAnHtTWLZnss8DaCFcuxURxr5_zHyVwVz61ThAW8SBL1akFbLhS7xUuGJ_h8sBjlrzqgzO-bUTIvlXFRdM7n_u-ug5YCVvuWOo6Hcbxhjzj2e5yY2tahHSQHJ0VmoeOGkuitbPlSx1WYgSGnOg8OUgpiOo767Bo7j-DuT4NF9dvkVHDHY7eN2cAsyshddM61VmIsfAAdNt_9VFdc-DD7tlbvfJ7X3EnuJpnhY01pHyW9YGKL9t9D2lx22uRjqM8Iy2a86mQQwVvp3iCpRFexDev_cw-7tmIBHeij-3aMZlZwq5dZIsFbPjCZiGz2FVSes-xx1jOpfUv6bZ76YQIKDFw4EDXrogb4-jhqSs28zHxL_ZyLW7CJzpddfrtglXDdJMwFAWfF7UHBF6-3zxqnAEzoQQDyO5j9S04inPFFwI40lKksFCxFOT0RhWJYzVPffCwk69Fq0hCjADMVzb_uIuviAgZzuV)
---

This PR includes the following changes:

- [x] Introduces two new helpers (`mkDerivation` wrappers)
  - `php.buildComposerProject` 
  - `php.mkComposerRepository` 
- [x] Introduces two new hooks
  - `php.composerHooks.composerRepositoryHook` 
  - `php.composerHooks.composerInstallHook`
- [x] Modify existing derivations (21)
  - Update derivations based on PHAR distribution to source distribution.
  - Bump derivation when it's needed
  - Remove unmaintained derivations (`drush`)
- [x] Add new derivations
  - `drush-launcher`: init at 0.10.2
  - `phpbench`: init at 1.2.10
  - `phpDocumentor`: init at 3.3.1 (+ upstream patch at https://github.com/phpDocumentor/phpDocumentor/pull/3518)
  - `robo`: init at 4.0.4
- [x] Documentation

This new helpers significantly simplifies the process of integrating applications such as Symfony App, Wordpress or even Drupal into Nix, streamlining development and deployment.

Below is a practical example demonstrating how to efficiently package Drupal using this approach:

![image](https://user-images.githubusercontent.com/252042/232751545-13e5a4ec-d7a7-4c5c-a326-832a617150dc.png)

Or magento2:

![image](https://user-images.githubusercontent.com/252042/232772396-b4b3ae04-55bb-472d-b214-8eb409d91322.png)

---

This PR offers substantial improvements, allowing the majority of PHP derivations that rely on PHAR-based distribution to be replaced with direct source code. As Nix builds and runs software in an isolated environment, it ensures there will be no conflicts, resulting in a more efficient and reliable system.

Now, the amount of PHP PHAR based softwares in Nix now: **Just one!**
  - Composer (_for building composer by sources only_)

## Remarks

- `phpcbf` is now merged in `phpcs` derivation
  Since it is now using the new builder which is able to create the symlinks automatically, installing phpcs installs at the same time `phpcs` and `phpcbf`. Therefore, `phpcbf` derivation is not needed anymore. 
- I noticed that Deployer has a unique release workflow, which involves making a commit, applying a tag to that commit, cleaning the repository, and committing the PHAR file on that same commit. Development then continues from the parent of that tagged commit. This process is illustrated in the attached image.

  ![image](https://user-images.githubusercontent.com/252042/232236662-847bdaff-41c1-422d-ab45-ff8e9d5ddea0.png)

  As a result, we cannot directly use the tagged version in the `src.rev` attribute. Instead, we have to use the parent commit of the tagged version. For example, in the case of tag [7.3.1](https://github.com/deployphp/deployer/commit/c5c5e79d4e57445918ed24a9cdd3d85b0f261de3), the parent commit is [d99377d7](https://github.com/deployphp/deployer/commit/d99377d71ebbc39a586b39486c5a92ef6d3b7074), which is precisely the revision I have used for the `src.rev` attribute. If you believe there is a better way to handle this situation, please feel free to suggest an alternative approach. I look forward to hearing your thoughts on this matter.  This is now fixed by using `rev = "v${f.version}^";`, thanks @jtojnar !
 
## Not so related commits

- Add `robo`  task runner (https://robo.li/)
- Removal of Drush since it is impossible to package `drush`  as a standalon tool anymore, see https://github.com/drush-ops/drush/pull/5537 and add `drush-launcher` as an alternative as suggested

## Upcoming PRs

- Ask each maintainers of these PHP programs to let the `composer.lock` file live in their project
  - deployer
  - pdepend
  - grumphp (@veewee)
  - phing
  - phpbench (@dantleech)
  - php-cs-fixer
  - php-parallel-lint
  - phpcs
  - phpmd
  - psysh
  - phpunit
  - wp-cli

- Automatically parse `composer.json` for extensions and instantiate the `php` attribute with these extensions enabled. This has already been done in https://github.com/loophp/nix-shell/, we just need to formalize it in here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225401
base-commit: cd6d4800edca7c9765f40a4416569911d7952b30
