From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sat, 14 Aug 2021 10:41:18 +0000
Message-ID: <130847.r730085116@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#pullrequestreview-730085116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- `qmk doctor` is green.
- Verified that I can compile and flash my keymap into ARM-based Teensy 4.1 (with `teensy-loader-cli` on `PATH`).
- Changes look okay:
  - [pyusb 1.2.0](https://github.com/pyusb/pyusb/releases/tag/v1.2.0), [1.2.1](https://github.com/pyusb/pyusb/releases/tag/v1.2.1)
  - [pyrsistent 0.18.0](https://github.com/tobgu/pyrsistent/blob/v0.18.0/CHANGES.txt#L3-L15)
    - contains a [BC break](https://github.com/tobgu/pyrsistent/pull/209) but only has two other reverse dependencies:
      - [`jsonschema`](https://github.com/Julian/jsonschema) does not seem to use freeze/thaw
      - [`eliot`](https://github.com/itamarst/eliot) uses thaw but its tests still pass

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
