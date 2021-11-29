From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: barrier-2.3.3: 5 advisories [8.8]
Date: Mon, 29 Nov 2021 14:35:27 +0000
Message-ID: <147857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147857
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=barrier&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=barrier+in%3Apath&type=Code)

* [ ] [CVE-2021-42072](https://nvd.nist.gov/vuln/detail/CVE-2021-42072) CVSSv3=8.8 (nixos-21.05)
* [ ] [CVE-2021-42073](https://nvd.nist.gov/vuln/detail/CVE-2021-42073) CVSSv3=8.2 (nixos-21.05)
* [ ] [CVE-2021-42074](https://nvd.nist.gov/vuln/detail/CVE-2021-42074) CVSSv3=7.5 (nixos-21.05)
* [ ] [CVE-2021-42075](https://nvd.nist.gov/vuln/detail/CVE-2021-42075) CVSSv3=7.5 (nixos-21.05)
* [ ] [CVE-2021-42076](https://nvd.nist.gov/vuln/detail/CVE-2021-42076) CVSSv3=7.5 (nixos-21.05)

## CVE details

### CVE-2021-42072

An issue was discovered in Barrier before 2.4.0. The barriers component (aka the server-side implementation of Barrier) does not sufficiently verify the identify of connecting clients. Clients can thus exploit weaknesses in the provided protocol to cause denial-of-service or stage further attacks that could lead to information leaks or integrity corruption.

### CVE-2021-42073

An issue was discovered in Barrier before 2.4.0. An attacker can enter an active session state with the barriers component (aka the server-side implementation of Barrier) simply by supplying a client label that identifies a valid client configuration. This label is "Unnamed" by default but could instead be guessed from hostnames or other publicly available information. In the active session state, an attacker can capture input device events from the server, and also modify the clipboard content on the server.

### CVE-2021-42074

An issue was discovered in Barrier before 2.3.4. An unauthenticated attacker can cause a segmentation fault in the barriers component (aka the server-side implementation of Barrier) by quickly opening and closing TCP connections while sending a Hello message for each TCP session.

### CVE-2021-42075

An issue was discovered in Barrier before 2.3.4. The barriers component (aka the server-side implementation of Barrier) does not correctly close file descriptors for established TCP connections. An unauthenticated remote attacker can thus cause file descriptor exhaustion in the server process, leading to denial of service.

### CVE-2021-42076

An issue was discovered in Barrier before 2.3.4. An attacker can cause memory exhaustion in the barriers component (aka the server-side implementation of Barrier) and barrierc by sending long TCP messages.

-----
Scanned versions: nixos-21.05: 4f37689c8a2.

Cc @phryneas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147857
