From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] php: add new Composer builder
Date: Wed, 09 Aug 2023 19:44:53 +0000
Message-ID: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing a new builder for PHP Composer-Based Applications

Ensuring reproducibility and stability of outputs is required even when using an external dependency manager (Composer). As such, we've explored several possible solutions.

1. The first attempt of this PR was using a [Fixed Output Derivation](https://bmcgee.ie/posts/2023/02/nix-what-are-fixed-output-derivations-and-why-use-them/) strategy, using the Composer cache. Although this solution rectified numerous issues, it was not entirely secure, as it was heavily dependent on Composer. If Composer implemented even a minor structural alteration in the cache structure, it could break all derivations based on this builder. As a result, we concluded that this solution wasn't ideal.

2. Our second attempt involved the use of [fossar/composition-c4](https://github.com/fossar/composition-c4). This project reads the `composer.lock` file and constructs a local Composer repository, which is then used to install the dependencies. However, as Import From Derivation (IFD) is not permitted in `nixpkgs`, this approach didn't serve as a feasible solution. Moreover, `path` type repositories are currently unsupported, adding another roadblock.

3. A proof-of-concept led to the creation of our last and final attempt; a custom Composer plugin, [`nix-community/composer-local-repo-plugin`](https://github.com/nix-community/composer-local-repo-plugin/) providing a new command. It mirrors the functionalities of `fossar/composition-c4` and is written in PHP. It relies entirely on Composer to create a local Composer repository, thus emerging as a solid solution.

~~Although this plugin is currently hosted under [my own name](https://github.com/drupol/composer-local-repo-plugin/), there is a consideration to host it elsewhere, a decision yet to be made.~~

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
- [x] Documentation

This new helpers significantly simplifies the process of integrating applications such as Symfony App, Wordpress or even Drupal into Nix, streamlining development and deployment.

Below is a practical example demonstrating how to efficiently package Drupal using this approach:

![image](https://user-images.githubusercontent.com/252042/232751545-13e5a4ec-d7a7-4c5c-a326-832a617150dc.png)

Or magento2:

![image](https://user-images.githubusercontent.com/252042/232772396-b4b3ae04-55bb-472d-b214-8eb409d91322.png)

## Todo

- [ ] Add a parameter that enable or disable the flag `--no-dev` 

## Upcoming PRs

- Add a new helper that parse `composer.json` for extensions and instantiate the adequate `php` attribute with these extensions enabled. This has already been done in https://github.com/loophp/nix-shell/, we just need to formalize it in here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248184
base-commit: f2784324122f7710b60a1dc2d992446fc7bd507a
