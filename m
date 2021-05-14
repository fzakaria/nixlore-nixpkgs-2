From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Fri, 14 May 2021 23:52:34 +0000
Message-ID: <122374.c841559397@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841559397
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afontaine just to clarify a bit. The best way to test would be to use the tool https://github.com/ydlr/mix2nix to generate a deps.nix file. We are in the process of integrating this tool into nixpkgs. Since this tool will generate nix code including buildMix, this will be part of that process.

I have a test.nix file that I generated for my elixir project.
```
{ pkgs ? import ../../nixpkgs { } }:
with pkgs; with beamPackages;

rec {
  gen_stage = buildMix rec {
    name = "gen_stage";
    version = "1.1.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "01ck7g58ll6shc83v7y9r5ggcfj2xi0bacq786xg4zigs2k3cavz";
    };

    beamDeps = [ ];
  };

  phoenix_live_dashboard = buildMix rec {
    name = "phoenix_live_dashboard";
    version = "0.4.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0mqfypsgi9678y6c73lrjrpvdnclmc08j3fcjx29x3hqb2g18lld";
    };

    beamDeps = [ ecto_psql_extras phoenix_html phoenix_live_view telemetry_metrics ];
  };

  phoenix_html = buildMix rec {
    name = "phoenix_html";
    version = "2.14.3";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "03z8r285znlg25yi47d4l59s7jq58y4dnhvbxgp16npkzykrgmpg";
    };

    beamDeps = [ plug ];
  };

  swoosh = buildMix rec {
    name = "swoosh";
    version = "0.25.6";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0azmsnam3zqagi3ydph4a0rnm6ckwfrpvlnl6wmq23g5hgqzi5sx";
    };

    beamDeps = [ cowboy hackney jason mime plug_cowboy ];
  };

  comeonin = buildMix rec {
    name = "comeonin";
    version = "5.3.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "012zr4s7b5bipng6yszqxkqr1lcv7imf8gyvxad56jachh1396fh";
    };

    beamDeps = [ ];
  };

  number = buildMix rec {
    name = "number";
    version = "1.0.3";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "060gr8r24mygkgvdwc0i8bvrwyygr5n14c54lrjsjb3b16y7nffx";
    };

    beamDeps = [ decimal ];
  };

  sobelow = buildMix rec {
    name = "sobelow";
    version = "0.11.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0g558rki9198a2plgdadsbjxaalyh6nhma84jf0g95pzgqx3d5wq";
    };

    beamDeps = [ jason ];
  };

  quantum = buildMix rec {
    name = "quantum";
    version = "3.3.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0rrgny21qcmh6grg0khwnxk7v11yrssihd017dw7x25kg89yz0rv";
    };

    beamDeps = [ crontab gen_stage telemetry ];
  };

  nimble_parsec = buildMix rec {
    name = "nimble_parsec";
    version = "1.1.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0jzmr0x3s6z16c74gvrk9aqc10brn6a1dwa8ywzr2vkhdgb35sq8";
    };

    beamDeps = [ ];
  };

  db_connection = buildMix rec {
    name = "db_connection";
    version = "2.4.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1j6psw0dxq1175b6zcqpm6vavv4n6sv72ji57l8b6qczmlhnqhdd";
    };

    beamDeps = [ connection telemetry ];
  };

  bcrypt_elixir = buildMix rec {
    name = "bcrypt_elixir";
    version = "2.3.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0s9psinz913l690xbcrl21m23zwinw4r2ypjgg7ybl3f9wfxd09c";
    };

    beamDeps = [ comeonin elixir_make ];
  };

  plug = buildMix rec {
    name = "plug";
    version = "1.11.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "07w83cx4xx90x4l1kmil4lpby55lpw83jfw3y08pqn5vxx7lwli3";
    };

    beamDeps = [ mime plug_crypto telemetry ];
  };

  telemetry = buildRebar3 rec {
    name = "telemetry";
    version = "0.4.3";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0hc0fr2bh97wah9ycpm7hb5jdqr5hnl1s3b2ibbbx9gxbwvbhwpb";
    };

    beamDeps = [ ];
  };

  hackney = buildRebar3 rec {
    name = "hackney";
    version = "1.17.4";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "05kbk3rpw2j3cb9pybikydxmi2nm5pidpx0jsm48av2mjr4zy5ny";
    };

    beamDeps = [ certifi idna metrics mimerl parse_trans ssl_verify_fun unicode_util_compat ];
  };

  phoenix_swoosh = buildMix rec {
    name = "phoenix_swoosh";
    version = "0.2.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "07vbcxhyf0yycp434qvhw0sv2yhd5qpf1br997051j61nfkvzwgb";
    };

    beamDeps = [ phoenix phoenix_html swoosh ];
  };

  table_rex = buildMix rec {
    name = "table_rex";
    version = "3.0.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1iqq3b90lbyx6ir3v4k4rnv7kj8vbc1h4zwslcq4ssmy9k97c9sq";
    };

    beamDeps = [ ];
  };

  unicode_util_compat = buildRebar3 rec {
    name = "unicode_util_compat";
    version = "0.7.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "08952lw8cjdw8w171lv8wqbrxc4rcmb3jhkrdb7n06gngpbfdvi5";
    };

    beamDeps = [ ];
  };

  plug_crypto = buildMix rec {
    name = "plug_crypto";
    version = "1.2.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1nxnxj62iv4yvm4771jbxpj3l4brn2crz053y12s998lv5x1qqw7";
    };

    beamDeps = [ ];
  };

  guardian = buildMix rec {
    name = "guardian";
    version = "2.1.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1y7hifpl34cvacwmp7r2izklmz3gp6c804r9l1mhvd76gjx8g6qq";
    };

    beamDeps = [ jose plug ];
  };

  ex_doc = buildMix rec {
    name = "ex_doc";
    version = "0.24.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1nmpdxydbc1khcayab98gfv7km2qrqmgp1s64kjdkf11x3cy2d71";
    };

    beamDeps = [ earmark_parser makeup_elixir makeup_erlang ];
  };

  parse_trans = buildRebar3 rec {
    name = "parse_trans";
    version = "3.3.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "12w8ai6b5s6b4hnvkav7hwxd846zdd74r32f84nkcmjzi1vrbk87";
    };

    beamDeps = [ ];
  };

  httpoison = buildMix rec {
    name = "httpoison";
    version = "1.8.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0fiwkdrbj7mmz449skp7laz2jdwsqn3svddncmicd46gk2m9w218";
    };

    beamDeps = [ hackney ];
  };

  crontab = buildMix rec {
    name = "crontab";
    version = "1.1.10";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1186lif7k8i8paqcp2k8ppxlpqsr8f4v8xh8k6bskvd0s64xhiqk";
    };

    beamDeps = [ ecto ];
  };

  phoenix_live_view = buildMix rec {
    name = "phoenix_live_view";
    version = "0.15.5";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1vy1imyy96wssd0g6z9h85hv5d2hz66drcclqr2fpgb5fgr0rj00";
    };

    beamDeps = [ jason phoenix phoenix_html telemetry ];
  };

  eflame = buildMix rec {
    name = "eflame";
    version = "1.0.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0kphkjlxg57r6xw1h0mrd6dsw49lix40ic70kl91743glra8ic70";
    };

    beamDeps = [ ];
  };

  plug_cowboy = buildMix rec {
    name = "plug_cowboy";
    version = "2.5.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "06p7rmx01fknkf0frvjjaqs3qsz6066aa41qyd378n72lljqjb2v";
    };

    # plug_cowboy
    beamDeps = [ cowboy plug telemetry ];
  };

  metrics = buildRebar3 rec {
    name = "metrics";
    version = "1.0.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "05lz15piphyhvvm3d1ldjyw0zsrvz50d2m5f2q3s8x2gvkfrmc39";
    };

    beamDeps = [ ];
  };

  makeup_erlang = buildMix rec {
    name = "makeup_erlang";
    version = "0.1.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1fvw0zr7vqd94vlj62xbqh0yrih1f7wwnmlj62rz0klax44hhk8p";
    };

    beamDeps = [ makeup ];
  };

  makeup_elixir = buildMix rec {
    name = "makeup_elixir";
    version = "0.15.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1j3fdjp915nq44c55gwysscryyqivjnaaign0wman1sb4drw2s6v";
    };

    beamDeps = [ makeup nimble_parsec ];
  };

  nimble_csv = buildMix rec {
    name = "nimble_csv";
    version = "1.1.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0gwsjjfprhdkd3xvwymlh8y2vn691zddxrlv8an2r0q2qddpb1p9";
    };

    beamDeps = [ ];
  };

  absinthe = buildMix rec {
    name = "absinthe";
    version = "1.6.4";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1bj1rpl4j9y47yi2h6pnw01nnry2s5idny4wkb5h9iw6dprir73f";
    };

    beamDeps = [ decimal nimble_parsec telemetry ];
  };

  phoenix = buildMix rec {
    name = "phoenix";
    version = "1.5.8";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0mfr691wb95ym4jj2jfrph0x5k1fha43phxnga61cdj85yix1pim";
    };

    beamDeps = [ jason phoenix_html phoenix_pubsub plug plug_cowboy plug_crypto telemetry ];
  };

  credo = buildMix rec {
    name = "credo";
    version = "1.5.5";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1pj7h9fk3i3rhxs65z8d64nwbnddhqj0dwy9bn2nm5cif2mj71nx";
    };

    beamDeps = [ bunt file_system jason ];
  };

  telemetry_metrics = buildMix rec {
    name = "telemetry_metrics";
    version = "0.6.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0gawj416w0fpc6vpz3c6xbbaw7z9rqhl791aa4skh92b8snngzjw";
    };

    beamDeps = [ telemetry ];
  };

  idna = buildRebar3 rec {
    name = "idna";
    version = "6.1.1";
    enableDebugInfo = true;

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1sjcjibl34sprpf1dgdmzfww24xlyy34lpj7mhcys4j4i6vnwdwj";
    };

    beamDeps = [ unicode_util_compat ];
  };

  decimal = buildMix rec {
    name = "decimal";
    version = "2.0.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0xzm8hfhn8q02rmg8cpgs68n5jz61wvqg7bxww9i1a6yanf6wril";
    };

    beamDeps = [ ];
  };

  jose = buildMix rec {
    name = "jose";
    version = "1.11.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1i8szzpmiqc7xdv0lp38ng9fild7c5182b4pzkx4qbydnfgnr3q7";
    };

    beamDeps = [ ];
  };

  excoveralls = buildMix rec {
    name = "excoveralls";
    version = "0.14.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "06h96r6qcbsafdvyfaq2xpvmca1dm3zfmrswv2y2186cn1w79wcl";
    };

    beamDeps = [ hackney jason ];
  };

  cloudex = buildMix rec {
    name = "cloudex";
    version = "1.4.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0c98ygga0cv2ii94vnbgdb7fiyzla4vpqriafy0vw6vcdrvdvxyf";
    };

    beamDeps = [ httpoison jason timex tzdata ];
  };

  phoenix_pubsub = buildMix rec {
    name = "phoenix_pubsub";
    version = "2.0.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0wgpa19l6xar0k2m117iz2kq3cw433llp07sqswpf5969y698bf5";
    };

    beamDeps = [ ];
  };

  gettext = buildMix rec {
    name = "gettext";
    version = "0.18.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1igmn69xzj5wpkblg3k9v7wa2fjc2j0cncwx0grk1pag7nqkgxgr";
    };

    beamDeps = [ ];
  };

  ecto_sql = buildMix rec {
    name = "ecto_sql";
    version = "3.6.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0y871vj9s54dmg8snqhdcml6p7ccmd8n67mxzszvcy2r5lzmrwv6";
    };

    beamDeps = [ db_connection ecto postgrex telemetry ];
  };

  jason = buildMix rec {
    name = "jason";
    version = "1.2.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0y91s7q8zlfqd037c1mhqdhrvrf60l4ax7lzya1y33h5y3sji8hq";
    };

    beamDeps = [ decimal ];
  };

  uri_query = buildMix rec {
    name = "uri_query";
    version = "0.1.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "037aw9m2w2kc5pmprzyzxbjiriw9kcijz6wb94v2ql4qdj0q3g73";
    };

    beamDeps = [ ];
  };

  connection = buildMix rec {
    name = "connection";
    version = "1.1.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1746n8ba11amp1xhwzp38yfii2h051za8ndxlwdykyqqljq1wb3j";
    };

    beamDeps = [ ];
  };

  cors_plug = buildMix rec {
    name = "cors_plug";
    version = "2.0.3";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1sls8rns2k48qrga0ngysbn9aknapmn3xfn28by1gqbcir0y2jpf";
    };

    beamDeps = [ plug ];
  };

  telemetry_poller = buildRebar3 rec {
    name = "telemetry_poller";
    version = "0.5.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1m1zcq65yz0wp1wx7mcy2iq37cyizbzrmv0c11x6xg0hj8375asc";
    };

    beamDeps = [ telemetry ];
  };

  mimerl = buildRebar3 rec {
    name = "mimerl";
    version = "1.2.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "08wkw73dy449n68ssrkz57gikfzqk3vfnf264s31jn5aa1b5hy7j";
    };

    beamDeps = [ ];
  };

  cowboy = buildErlangMk rec {
    name = "cowboy";
    version = "2.8.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "12mcbyqyxjynzldcfm7kbpxb7l7swqyq0x9c2m6nvjaalzxy8hs6";
    };

    beamDeps = [ cowlib ranch ];
  };

  exprintf = buildMix rec {
    name = "exprintf";
    version = "0.2.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0a6s05hfs1hymb40rkn72lwn836nqlrjbj7wfxmfb45yh34fi810";
    };

    beamDeps = [ ];
  };

  ecto_psql_extras = buildMix rec {
    name = "ecto_psql_extras";
    version = "0.6.4";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1kwqqx9z24hzd7wln7lx64v3snf1v8n5297jn6lir7irvm5hr8c1";
    };

    beamDeps = [ ecto_sql postgrex table_rex ];
  };

  tzdata = buildMix rec {
    name = "tzdata";
    version = "1.1.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0d20s66kr7yqjrsp0b7ym85v8aqivk90d28frxdxrls8kdrm7x0q";
    };

    beamDeps = [ hackney ];
  };

  observer_cli = buildMix rec {
    name = "observer_cli";
    version = "1.6.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1cwzl53d3aspqlkm0xmzgjj4xmbzzpgwnhwy8qgzz7abfqcy661l";
    };

    beamDeps = [ recon ];
  };

  makeup = buildMix rec {
    name = "makeup";
    version = "1.0.5";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1a9cp9zp85yfybhdxapi9haa1yykzq91bw8abmk0qp1z5p05i8fg";
    };

    beamDeps = [ nimble_parsec ];
  };

  ecto = buildMix rec {
    name = "ecto";
    version = "3.6.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0lv5mypffqaxqkzhv78d9qvhdy4ckxs8lj150ygv2iq4k552kcyb";
    };

    beamDeps = [ decimal jason telemetry ];
  };

  combine = buildMix rec {
    name = "combine";
    version = "0.10.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "06s5y8b0snr1s5ax9v3s7rc6c8xf5vj6878d1mc7cc07j0bvq78v";
    };

    beamDeps = [ ];
  };

  dialyxir = buildMix rec {
    name = "dialyxir";
    version = "1.1.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "16hbdhkbqq69v452vx3c0d26mmadkmwr6nvdpr72c5azqi4qxsh7";
    };

    beamDeps = [ erlex ];
  };

  sentry = buildMix rec {
    name = "sentry";
    version = "8.0.5";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0z2bpm4j0x5liyw3d4575x7pc7s2vy54qs9ygdnqhbpmvfgq6wj9";
    };

    beamDeps = [ hackney jason plug plug_cowboy ];
  };

  earmark_parser = buildMix rec {
    name = "earmark_parser";
    version = "1.4.13";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1fhlh9bnph5nqdhy7w69xzb7lra1b3v16mk4yb947bx0ydmc40nn";
    };

    beamDeps = [ ];
  };

  ssl_verify_fun = buildMix rec {
    name = "ssl_verify_fun";
    version = "1.1.6";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1026l1z1jh25z8bfrhaw0ryk5gprhrpnirq877zqhg253x3x5c5x";
    };

    beamDeps = [ ];
  };

  phoenix_ecto = buildMix rec {
    name = "phoenix_ecto";
    version = "4.2.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1h23fy3pylaszh3l2zafq1a7fjwlwb3yw7dy09p0mb4wi6p1p2j7";
    };

    beamDeps = [ ecto phoenix_html plug ];
  };

  mutex = buildMix rec {
    name = "mutex";
    version = "1.3.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0nfyzwvz3a3lvsaxs9pvb5qg6a1nb6966m83f3m0la8zr50sdvv0";
    };

    beamDeps = [ ];
  };

  inet_cidr = buildMix rec {
    name = "inet_cidr";
    version = "1.0.4";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1g61i08cizr99ivy050lv8fmvnwia9zmipfvlwff8jkhi40x78k4";
    };

    beamDeps = [ ];
  };

  certifi = buildRebar3 rec {
    name = "certifi";
    version = "2.6.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0zmvagzisnk7lj5pfipl19mjq9wn70i339hpbkfljf0vk6s9fk2j";
    };

    beamDeps = [ ];
  };

  elixir_make = buildMix rec {
    name = "elixir_make";
    version = "0.6.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1na8agkks1hrwq1lxfj4yd96bvfcs4hk7mbra9z6lli2vanrxr03";
    };

    beamDeps = [ ];
  };

  postgrex = buildMix rec {
    name = "postgrex";
    version = "0.15.9";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1vmd63vxwz8knid424b0rbp200vj7q7rz3xp98yj5cjc7q81j1v1";
    };

    beamDeps = [ connection db_connection decimal jason ];
  };

  absinthe_plug = buildMix rec {
    name = "absinthe_plug";
    version = "1.5.8";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0nkfk5gqbg8yvlysgxfcak7y4lsy8q2jfyqyhql5hwvvciv43c5v";
    };

    beamDeps = [ absinthe plug ];
  };

  erlex = buildMix rec {
    name = "erlex";
    version = "0.2.6";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0x8c1j62y748ldvlh46sxzv5514rpzm809vxn594vd7y25by5lif";
    };

    beamDeps = [ ];
  };

  proquint = buildMix rec {
    name = "proquint";
    version = "1.0.2";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1wwgqz60pwddxbw780wlcn3sjg5ghjhh8lpm74dj1rk7x8wgviib";
    };

    beamDeps = [ ];
  };

  phoenix_live_reload = buildMix rec {
    name = "phoenix_live_reload";
    version = "1.3.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1vx5flhkycn6w0gv6sg4b51b7vxwkzi9kccbpjr1qnmqmfsjdbpk";
    };

    beamDeps = [ file_system phoenix ];
  };

  stripity_stripe = buildMix rec {
    name = "stripity_stripe";
    version = "2.9.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0l6ba15f74x6b69j0bm8ihfhh735nkyj5dm549wqk929p58jyw12";
    };

    beamDeps = [ hackney jason uri_query ];
  };

  ranch = buildRebar3 rec {
    name = "ranch";
    version = "1.7.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1my7mz3x7a1fmjyin55nn1fr2d2rl3y64qf3kpcidxvxg0kqa7a5";
    };

    beamDeps = [ ];
  };

  bunt = buildMix rec {
    name = "bunt";
    version = "0.2.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0lw3v9kwbbcy1v6ygziiky887gffwwmxvyg4r1v0zm71kzhcgxbs";
    };

    beamDeps = [ ];
  };

  cowlib = buildRebar3 rec {
    name = "cowlib";
    version = "2.9.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0w318ynls1iqvl5p8icyfbhysf12qvhr220narhrj3d78315s5z4";
    };

    beamDeps = [ ];
  };

  recon = buildMix rec {
    name = "recon";
    version = "2.5.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0j26nin8h3zzypppkdxsjiwgjc8jm8n73b6cikvdh8h1snvcc8ap";
    };

    beamDeps = [ ];
  };

  timex = buildMix rec {
    name = "timex";
    version = "3.7.5";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1r3l50p8f8mxgghh079v1y5g02kzqr15ijbi7mkfzwl0lvf0hmm1";
    };

    beamDeps = [ combine gettext tzdata ];
  };

  # cowboy_telemetry = buildRebar3 rec {
  #   name = "cowboy_telemetry";
  #   version = "0.3.1";
  #   enableDebugInfo = true;
  #   src = fetchHex {
  #     pkg = "${name}";
  #     version = "${version}";
  #     sha256 = "1bzhcdq12p837cii2jgvzjyrffiwgm5bsb1pra2an3hkcqrzsvis";
  #   };

  #   beamDeps = [ cowboy telemetry ];
  # };

  remote_ip = buildMix rec {
    name = "remote_ip";
    version = "0.2.1";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1q78grmmscb4n4qkc1i3754vij25iyh1dq9pkxqxag6cc6jb2yif";
    };

    beamDeps = [ combine inet_cidr plug ];
  };

  mime = buildMix rec {
    name = "mime";
    version = "1.6.0";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "19qrpnmaf3w8bblvkv6z5g82hzd10rhc7bqxvqyi88c37xhsi89i";
    };

    beamDeps = [ ];
  };

  exprof = buildMix rec {
    name = "exprof";
    version = "0.2.4";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "0mv9218jbwrn5v1idcfknrywqd4hp75nl5a9sxsiqhpwdavbr108";
    };

    beamDeps = [ exprintf ];
  };

  file_system = buildMix rec {
    name = "file_system";
    version = "0.2.10";

    src = fetchHex {
      pkg = "${name}";
      version = "${version}";
      sha256 = "1p0myxmnjjds8bbg69dd6fvhk8q3n7lb78zd4qvmjajnzgdmw6a1";
    };

    beamDeps = [ ];
  };

}
```
(you will have to replace with the correct location of nixpkgs that include buildMix)

Feel free to update this if you need anything else.
