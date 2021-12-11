From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2021-44228 (Apache log4j) tracking issue
Date: Sat, 11 Dec 2021 18:45:10 +0000
Message-ID: <150288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150288
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `nix-locate` to find instances of log4j v2 (possibly affected by CVE-2021-44228).

```
nix-locate -1 log4j-core-2 | uniq | tr '\n' ' '
nix-locate -1 log4j-api-2 | uniq | tr '\n' ' '
```

Packages listed below contain a log4j jar. Note that shipping the log4j jar does not imply vulnerability nor exploitability. This list is not exhaustive for many reasons (using 21.11 as `nix-locate` index; packages not cached thus not indexed).

**Not vulnerable** means I believe 21.05/21.11/unstable is not affected.

  | Package           | Status
  | ----------------- | ------
  | apache-jena       |  **Fixed** https://github.com/NixOS/nixpkgs/pull/150610 https://github.com/NixOS/nixpkgs/pull/150650 - 21.05?
  | arduino-core      |  Upstream fix [released](https://github.com/arduino/Arduino), not packaged
  | arduino           |  Upstream fix [released](https://github.com/arduino/Arduino), not packaged
  | elasticsearch7 |  **Fixed** #150879 #150986
  | elasticsearch6 |  **Fixed** #150879 #150986
  | elasticsearch6-oss |  **Fixed** #150879 #150986
  | flink             |  Upstream fix [released](https://flink.apache.org/news/2021/12/16/log4j-patch-releases.html) - https://github.com/NixOS/nixpkgs/pull/151776
  | ghidra-bin        |  **Fixed** https://github.com/NixOS/nixpkgs/pull/150154 https://github.com/NixOS/nixpkgs/pull/150159 https://github.com/NixOS/nixpkgs/pull/150211
  | graylog        |  **Fixed** https://github.com/NixOS/nixpkgs/pull/150511 https://github.com/NixOS/nixpkgs/pull/150594 https://github.com/NixOS/nixpkgs/pull/150904
  | igv               |  [Upstream fixed](https://github.com/igvteam/igv/tags), not packaged
  | jitsi-videobridge | **Not vulnerable** https://github.com/NixOS/nixpkgs/pull/150021 https://github.com/NixOS/nixpkgs/pull/150027 (missing 21.05 backport) _Upstream: Jitsi-videobridge instances older than 2.1-504 (May 2021) with callstats enabled should be updated to 2.1-504 or newer_ ([source](https://community.jitsi.org/t/cve-2021-44228-and-jitsi-components/108844))
  | jmeter            |  **Fixed** #151080 #151087
  | logstash6     | **Fixed** #150879 #150986
  | logstash7     | **Fixed** #150879 #150986
  | logstash6-oss     | **Fixed** #150879 #150986
  | logstash7-oss     | **Fixed** #150879 #150986
  | signald           |  **Fixed** #150479 #150523 #150526
  | solr              |  8.11.1 [released](https://dlcdn.apache.org/lucene/solr/) (2.16.0), not packaged - mitigated by adding [`services.solr.extraJavaOptions = [ "-Dlog4j.formatMsgNoLookups=true" ];`](https://solr.apache.org/security.html#apache-solr-affected-by-apache-log4j-cve-2021-44228) to your configuration
  | storm             |  Upstream [fixed](https://github.com/apache/storm/commit/07be3ed337b184e055463d84fe8aa6c636cbe8b2) (2.17.0), but unreleased
  | xmlbeans          |  Upstream [fixed](https://github.com/apache/xmlbeans/commit/b00548073597b6cc1432d9f6790d975ac35ec567) (2.17.0)  but [unreleased](https://github.com/apache/xmlbeans/tags)
  | zap               |  **Fixed** (2.15.0) #150289 #150406 #150295 (no 2.17.0 released planned [source](https://github.com/zaproxy/zaproxy/issues/6980))
  | keycloak       | **Not vulnerable** [source](https://github.com/keycloak/keycloak/discussions/9078)
  | unifi[6]          | **Mitigated** https://github.com/NixOS/nixpkgs/pull/150329 https://github.com/NixOS/nixpkgs/pull/150329 https://github.com/NixOS/nixpkgs/pull/150425 https://github.com/NixOS/nixpkgs/pull/151145 https://github.com/NixOS/nixpkgs/pull/151179 https://github.com/NixOS/nixpkgs/pull/151178

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150288
