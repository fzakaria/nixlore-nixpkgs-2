From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Tue, 25 Apr 2023 11:48:36 +0000
Message-ID: <224611.r1399738353@nixpkgs.nixlore.dev>
In-Reply-To: <224611@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#pullrequestreview-1399738353
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(Note: I work in the same team as Sarah)

Looking good. Have tested different configs -   works fine.

´mkRenamedOptionModule´ part works fine - ala:
`trace: warning: The option `services.apache-kafka.brokerId' defined in `/home/ers/work/deployments/deployments/kafka/kafka.nix' has been renamed to `services.apache-kafka.settings."\"broker.id\""'.`

Running tests from  `nixpkgs-review pr 224611` works fine.

Here at DBC we have tested the module with both zookeeper and kraft kafka clusters - works fine.

Approved.

Note: New options from manual:
`services.apache-kafka.enable

    Whether to enable Apache Kafka event streaming broker.

    Type: boolean

    Default: false

    Example: true

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.package

    The kafka package to use

    Type: package

    Default: pkgs.apacheKafka

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.clusterId

    KRaft mode ClusterId used for formatting log directories. Can be generated with kafka-storage.sh random-uuid

    Type: null or string

    Default: null

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.formatLogDirs

    Whether to format log dirs in KRaft mode if all log dirs are unformatted, ie. they contain no meta.properties.

    Type: boolean

    Default: false

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.formatLogDirsIgnoreFormatted

    Whether to ignore already formatted log dirs when formatting log dirs, instead of failing. Useful when replacing or adding disks.

    Type: boolean

    Default: false

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.jre

    The JRE with which to run Kafka

    Type: package

    Default: pkgs.apacheKafka.passthru.jre

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.jvmOptions

    Extra command line options for the JVM running Kafka.

    Type: list of string

    Default: [ ]

    Example:

    [
      "-Djava.net.preferIPv4Stack=true"
      "-Dcom.sun.management.jmxremote"
      "-Dcom.sun.management.jmxremote.local.only=true"
    ]

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.log4jProperties

    Kafka log4j property configuration.

    Type: strings concatenated with “\n”

    Default:

    ''
      log4j.rootLogger=INFO, stdout

      log4j.appender.stdout=org.apache.log4j.ConsoleAppender
      log4j.appender.stdout.layout=org.apache.log4j.PatternLayout
      log4j.appender.stdout.layout.ConversionPattern=[%d] %p %m (%c)%n
    ''

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.serverProperties

    Literal server.properties content. Will be appended to the config after services.apache-kafka.settings

    Type: strings concatenated with “\n”

    Default: ""

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.settings

    Kafka broker configuration server.properties.

    Note that .properties files contain mappings from string to string. Keys with dots are NOT represented by nested attrs in these settings, but instead as quoted strings (ie. settings."broker.id", NOT settings.broker.id).

    Type: lazy attribute set of (null or boolean or signed integer or string or list of (boolean or signed integer or string))

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.settings."broker.id"

    Broker ID. -1 or null to auto-allocate in zookeeper mode.

    Type: null or signed integer

    Default: null

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.settings.listeners

    Kafka Listener List. See listeners.

    Type: list of string

    Default:

    [
      "PLAINTEXT://localhost:9092"
    ]

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix>
services.apache-kafka.settings."log.dirs"

    Log file directories.

    Type: list of path

    Declared by:
    <nixpkgs/nixos/modules/services/misc/apache-kafka.nix> `

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
