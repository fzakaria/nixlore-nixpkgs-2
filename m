From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baserow is broken
Date: Mon, 29 Aug 2022 22:05:26 +0000
Message-ID: <188212.c1230912156@nixpkgs.nixlore.dev>
In-Reply-To: <188212@nixpkgs.nixlore.dev>
References: <188212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188212#issuecomment-1230912156
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like that the modules from `uvicorn[standard]` are missing. Solution could be as simple as adding something like `] ++ python3.pkgs.uvicorn.optional-dependencies.standard;`.

It is not enough.
```
Requirement already satisfied: uvloop in /nix/store/rkrr8x4gvjvdzbv57calbc8kmx6mmhl3-python3.10-uvloop-0.16.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.16.0)
Requirement already satisfied: automat in /nix/store/arl2vmwfcpmjyz9jg15p3ap7kj51vgwc-python3.10-automat-20.2.0/lib/python3.10/site-packages (from baserow==1.10.2) (20.2.0)
Requirement already satisfied: certifi in /nix/store/cjm78avl61yh2zdfhl8mjj48jzklyhx8-python3.10-certifi-2022.06.15/lib/python3.10/site-packages (from baserow==1.10.2) (2022.6.15)
Requirement already satisfied: channels in /nix/store/a7c5icyk893g9vvd7apc8kk4jdjhj79j-python3.10-channels-3.0.5/lib/python3.10/site-packages (from baserow==1.10.2) (3.0.5)
Requirement already satisfied: click-plugins in /nix/store/8iamh6w5x7xgsp1ni2nndlcnjli1svll-python3.10-click-plugins-1.1.1/lib/python3.10/site-packages (from baserow==1.10.2) (1.1.1)
Requirement already satisfied: gunicorn in /nix/store/8vgcaj628qjnv1nz0f1352bph3hbr409-python3.10-gunicorn-20.1.0/lib/python3.10/site-packages (from baserow==1.10.2) (20.1.0)
Requirement already satisfied: click in /nix/store/j9fvqzwwwcsivfbdx6al3xfylkkigj8w-python3.10-click-8.1.3/lib/python3.10/site-packages (from baserow==1.10.2) (8.1.3)
Requirement already satisfied: incremental in /nix/store/sjsij2938idk0j3wghhk3saz72bndarq-python3.10-incremental-21.3.0/lib/python3.10/site-packages (from baserow==1.10.2) (21.3.0)
Requirement already satisfied: pytz in /nix/store/7hgcwz4l2l801qc9qsqkq2kj7awj668q-python3.10-pytz-2022.1/lib/python3.10/site-packages (from baserow==1.10.2) (2022.1)
Requirement already satisfied: pyjwt[crypto] in /nix/store/cmi2ryfm1vrq3bk0haivp60w7ivbmabs-python3.10-pyjwt-2.4.0/lib/python3.10/site-packages (from baserow==1.10.2) (2.4.0)
Requirement already satisfied: botocore in /nix/store/g7pc0jyshbc0b29hwnm811qwvb64px5f-python3.10-botocore-1.27.42/lib/python3.10/site-packages (from baserow==1.10.2) (1.27.42)
Requirement already satisfied: hiredis in /nix/store/1lsjw00zxyilwvxmxs9hv2p9mvipjjah-python3.10-hiredis-2.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (2.0.0)
Requirement already satisfied: autobahn in /nix/store/kfdspv3lbqfwby87fy86hxbhg90ig1y6-python3.10-autobahn-22.6.1/lib/python3.10/site-packages (from baserow==1.10.2) (22.6.1)
Requirement already satisfied: pyrsistent in /nix/store/nk344iszb5zwl5w1hzq9jnpf480m5sxm-python3.10-pyrsistent-0.18.1/lib/python3.10/site-packages (from baserow==1.10.2) (0.18.1)
Requirement already satisfied: pyopenssl in /nix/store/6l5fj0m0hzhjqvimkwvdxdnkjfaiz57a-python3.10-pyopenssl-22.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (22.0.0)
Requirement already satisfied: itsdangerous in /nix/store/8aikqbkkydphfxfll9iwlzhmpps9kyms-python3.10-itsdangerous-2.1.2/lib/python3.10/site-packages (from baserow==1.10.2) (2.1.2)
Requirement already satisfied: dj-database-url in /nix/store/6dpl98kg9knsvhs55ks5262ridlhf23x-python3.10-dj-database-url-0.5.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.5.0)
Requirement already satisfied: twisted[tls] in /nix/store/s1c8jckf1m8330fjhl5c1qpgmvl85pr2-python3.10-twisted-22.4.0/lib/python3.10/site-packages (from baserow==1.10.2) (22.4.0)
Requirement already satisfied: drf-jwt in /nix/store/0pl3d0ji0iv1mrk55mqfms9742cz1b49-python3.10-drf-jwt-1.19.2/lib/python3.10/site-packages (from baserow==1.10.2) (1.19.2)
Requirement already satisfied: jsonschema in /nix/store/k6s5jmyydbndh9iih1j6sl8xf3f09pi7-python3.10-jsonschema-4.9.1/lib/python3.10/site-packages (from baserow==1.10.2) (4.9.1)
Requirement already satisfied: uritemplate in /nix/store/4wcpkgficid0qpbh62i73vrg2lh80pkx-python3.10-uritemplate-4.1.1/lib/python3.10/site-packages (from baserow==1.10.2) (4.1.1)
Requirement already satisfied: tenacity in /nix/store/zvjwzpibip3f08b8jsd7p6rn6i8pbkwi-python3.10-tenacity-8.0.1/lib/python3.10/site-packages (from baserow==1.10.2) (8.0.1)
Requirement already satisfied: unicodecsv in /nix/store/y86f7cgamdipm4qx6xmlya20ycb71czb-python3.10-unicodecsv-0.14.1/lib/python3.10/site-packages (from baserow==1.10.2) (0.14.1)
Requirement already satisfied: txaio in /nix/store/ga3kwjfgf4h1w92hn707bkr8wgmk681l-python3.10-txaio-22.2.1/lib/python3.10/site-packages (from baserow==1.10.2) (22.2.1)
Requirement already satisfied: click-repl in /nix/store/47l7f187b2b0wjpk74j52lrk9yzwwlkj-python3.10-click-repl-0.2.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.2.0)
Requirement already satisfied: idna in /nix/store/zjalf8pzgpn8dfisbd8i7xbdpcnn2cc4-python3.10-idna-3.3/lib/python3.10/site-packages (from baserow==1.10.2) (3.3)
Requirement already satisfied: django-storages in /nix/store/l996g40kqsff3hwp6i6n9k7hfbrzha4k-python3.10-django-storages-1.13.1/lib/python3.10/site-packages (from baserow==1.10.2) (1.13.1)
Requirement already satisfied: async-timeout in /nix/store/qzid8z28s5x0i56q9pw8sx008yrsk24j-python3.10-async-timeout-4.0.2/lib/python3.10/site-packages (from baserow==1.10.2) (4.0.2)
Requirement already satisfied: django-celery-email in /nix/store/iixkzb655glr8mm2grkql4jl9jvrv4p3-python3.10-django-celery-email-3.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (3.0.0)
Requirement already satisfied: psycopg2 in /nix/store/mgbc82r1w160wwhfpm5xmfpz4bksmpx8-python3.10-psycopg2-2.9.3/lib/python3.10/site-packages (from baserow==1.10.2) (2.9.3)
Requirement already satisfied: importlib-resources in /nix/store/l0a5fb67hj4f4q57qwsd9c1a0mna50xy-python3.10-importlib-resources-5.8.0/lib/python3.10/site-packages (from baserow==1.10.2) (5.8.0)
Requirement already satisfied: pyasn1-modules in /nix/store/yjclidifamyvkyjwqk10c0617fc67nyg-python3.10-pyasn1-modules-0.2.8/lib/python3.10/site-packages (from baserow==1.10.2) (0.2.8)
Requirement already satisfied: service-identity in /nix/store/5kzvmyyggnjpjrk68sm0hflgv45cvyph-python3.10-service-identity-21.1.0/lib/python3.10/site-packages (from baserow==1.10.2) (21.1.0)
Requirement already satisfied: asgiref in /nix/store/wr8fklzw183j22khr0w7kmyqy5b7jxa7-python3.10-asgiref-3.5.2/lib/python3.10/site-packages (from baserow==1.10.2) (3.5.2)
Requirement already satisfied: uvicorn[standard] in /nix/store/h0pz2jg2fww025vk693fwng4xvvx1q8z-python3.10-uvicorn-0.18.2/lib/python3.10/site-packages (from baserow==1.10.2) (0.18.2)
Requirement already satisfied: django-celery-beat in /nix/store/w2qlr25zf3grq68d2vkzjddqrcnn5ank-python3.10-django-celery-beat-2.3.0/lib/python3.10/site-packages (from baserow==1.10.2) (2.3.0)
Requirement already satisfied: django-health-check in /nix/store/jqqhl6n8h1ry16zhdq9dk37hrp10mi90-python3.10-django-health-check-3.16.5/lib/python3.10/site-packages (from baserow==1.10.2) (0.1.dev1+gec87130.d19800102)
Requirement already satisfied: websockets in /nix/store/pmi5ph9x72pi1k8gcp0licp72nw1cpim-python3.10-websockets-10.3/lib/python3.10/site-packages (from baserow==1.10.2) (10.3)
Requirement already satisfied: watchgod in /nix/store/bcks5f13q420ky6ldfbkxp5qhy6y6lda-python3.10-watchgod-0.8.2/lib/python3.10/site-packages (from baserow==1.10.2) (0.8.2)
Requirement already satisfied: django-timezone-field in /nix/store/fmvixcvzv9kf400hj3pp740v97fxpddq-python3.10-django-timezone-field-5.0/lib/python3.10/site-packages (from baserow==1.10.2) (5.0)
Requirement already satisfied: vine in /nix/store/md7sngb6n257njr4qjv22icb29nj8251-python3.10-vine-5.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (5.0.0)
Requirement already satisfied: kombu in /nix/store/frz6mi7dwdz0pjf1h1dwpl681kpxf6wk-python3.10-kombu-5.2.4/lib/python3.10/site-packages (from baserow==1.10.2) (5.2.4)
Requirement already satisfied: daphne in /nix/store/6fd6v75zac56wcmvj3rj13ybm7cdjbs7-python3.10-daphne-3.0.2/lib/python3.10/site-packages (from baserow==1.10.2) (3.0.2)
Requirement already satisfied: click-didyoumean in /nix/store/1rrppgvrnpzc1d5lsz8vwwfy7gfasb23-python3.10-click-didyoumean-0.3.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.3.0)
Requirement already satisfied: text-unidecode in /nix/store/pxi7mlxxpdxxrb00s7fssf4bcjvb52s7-python3.10-text-unidecode-1.3/lib/python3.10/site-packages (from baserow==1.10.2) (1.3)
Requirement already satisfied: pillow in /nix/store/p04s8rxk8r0vjwb9k73dmdakr00xzg35-python3.10-pillow-9.2.0/lib/python3.10/site-packages (from baserow==1.10.2) (9.2.0)
Requirement already satisfied: celery-redbeat in /nix/store/zv9x58yfp4jxslwg5k9198fq9k8npwjq-python3.10-celery-redbeat-2.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (2.0.0)
Requirement already satisfied: billiard in /nix/store/ajwm2n5jjhzpdhky9g6ky1hvyclgs8pz-python3.10-billiard-4.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (4.0.0)
Requirement already satisfied: pyyaml in /nix/store/9h4c5yr5d4s8b02a5bd998x72jg72r3d-python3.10-pyyaml-6.0/lib/python3.10/site-packages (from baserow==1.10.2) (6.0)
Requirement already satisfied: sqlparse in /nix/store/2ki3vz09h1fmid2v0ky5yk7pgj3zlah0-python3.10-sqlparse-0.4.2/lib/python3.10/site-packages (from baserow==1.10.2) (0.4.2)
Requirement already satisfied: channels-redis in /nix/store/kv424bqhalv78mrb2nf1b6yynwbpxwhy-python3.10-channels-redis-3.4.1/lib/python3.10/site-packages (from baserow==1.10.2) (3.4.1)
Requirement already satisfied: msgpack in /nix/store/cap6bc61p5wyb4x3rcc24qb0cs401na1-python3.10-msgpack-1.0.4/lib/python3.10/site-packages (from baserow==1.10.2) (1.0.4)
Requirement already satisfied: cffi in /nix/store/zhjp86g0a7qqffqrgwsifkhr4w8qf2np-python3.10-cffi-1.15.1/lib/python3.10/site-packages (from baserow==1.10.2) (1.15.1)
Requirement already satisfied: constantly in /nix/store/dnd6j7aix372c58gvhfg0006gfz472lm-python3.10-constantly-15.1.0/lib/python3.10/site-packages (from baserow==1.10.2) (15.1.0)
Requirement already satisfied: ndg-httpsclient in /nix/store/912z50jkqimr88jzgbxjcgnr6b18gj6p-python3.10-ndg-httpsclient-0.5.1/lib/python3.10/site-packages (from baserow==1.10.2) (0.5.1)
Requirement already satisfied: wrapt in /nix/store/f8p0pvagikkywhyvmqz4yjsimahw12s6-python3.10-wrapt-1.13.3/lib/python3.10/site-packages (from baserow==1.10.2) (1.13.3)
Requirement already satisfied: pycparser in /nix/store/y1acw7hsskcj9jbyv3ngdk0m3ndbzn6a-python3.10-pycparser-2.21/lib/python3.10/site-packages (from baserow==1.10.2) (2.21)
Requirement already satisfied: cached-property in /nix/store/jszzid5zs7p1qq9n8136j63ixd6z0fwr-python3.10-cached-property-1.5.2/lib/python3.10/site-packages (from baserow==1.10.2) (1.5.2)
Requirement already satisfied: cryptography in /nix/store/lrxvigqwn42anhc0llr2splfrrr40ppg-python3.10-cryptography-37.0.4/lib/python3.10/site-packages (from baserow==1.10.2) (37.0.4)
Requirement already satisfied: wcwidth in /nix/store/0cjajy1445fq65gii63h6j5bfryqgsav-python3.10-wcwidth-0.2.5/lib/python3.10/site-packages (from baserow==1.10.2) (0.2.5)
Requirement already satisfied: django-redis in /nix/store/3yqnpabf5zxy5wnq6rsal98k0prjrlmp-python3.10-django-redis-5.2.0/lib/python3.10/site-packages (from baserow==1.10.2) (5.2.0)
Requirement already satisfied: charset-normalizer in /nix/store/jjp991973bp1a8f72cl5h2lzpyg0c840-python3.10-charset-normalizer-2.1.0/lib/python3.10/site-packages (from baserow==1.10.2) (2.1.0)
Requirement already satisfied: typing-extensions in /nix/store/0469q27959wsvlx45dscghsqbvmbkghg-python3.10-typing-extensions-4.3.0/lib/python3.10/site-packages (from baserow==1.10.2) (4.3.0)
Requirement already satisfied: boto3 in /nix/store/g1k4qj5yi2q9jg3rsnl08r0687vxccg5-python3.10-boto3-1.24.42/lib/python3.10/site-packages (from baserow==1.10.2) (1.24.42)
Requirement already satisfied: celery[redis] in /nix/store/kyvrjaps7f7q69ab5mx6hjy7bwp5jg2c-python3.10-celery-5.2.7/lib/python3.10/site-packages (from baserow==1.10.2) (5.2.7)
Requirement already satisfied: faker in /nix/store/6hlvz80yvzcmghqmcc5jgiw0z90riijx-python3.10-faker-13.15.0/lib/python3.10/site-packages (from baserow==1.10.2) (13.15.0)
Requirement already satisfied: deprecated in /nix/store/j4wfa0b1m0lwxbm8x6jrmhnan8j05yx7-python3.10-deprecated-1.2.13/lib/python3.10/site-packages (from baserow==1.10.2) (1.2.13)
Requirement already satisfied: django-appconf in /nix/store/13022yid1vibj6mbkgwsq5j4ibf1fmj6-python3.10-django-appconf-1.0.5/lib/python3.10/site-packages (from baserow==1.10.2) (1.0.5)
Requirement already satisfied: s3transfer in /nix/store/qgngszxq4jzkvac92mv4fz8pxydqpdr0-python3.10-s3transfer-0.6.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.6.0)
Requirement already satisfied: packaging in /nix/store/bxb11lf1c2wa7q99hp7njw2dx2w1kms2-python3.10-packaging-21.3/lib/python3.10/site-packages (from baserow==1.10.2) (21.3)
Requirement already satisfied: zipp in /nix/store/q60c2qf5fpjc1s8wipngyxw8v55l0kgn-python3.10-zipp-3.8.1/lib/python3.10/site-packages (from baserow==1.10.2) (3.8.1)
Requirement already satisfied: advocate in /nix/store/azjakd2mmblfp46srwcdp0idwby03xms-python3.10-advocate-1.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (1.0.0)
Requirement already satisfied: urllib3 in /nix/store/iv1zbhhxflbym1mjwm8vaalq27w9w8hy-python3.10-urllib3-1.26.11/lib/python3.10/site-packages (from baserow==1.10.2) (1.26.11)
Requirement already satisfied: redis in /nix/store/7npq6gnbn16zhssppvhq59jizhsfiqrg-python3.10-redis-4.3.4/lib/python3.10/site-packages (from baserow==1.10.2) (4.3.4)
Requirement already satisfied: djangorestframework in /nix/store/xi2za6ypbcz5hq1zdas5gvyqkbclm3v5-python3.10-djangorestframework-3.13.1/lib/python3.10/site-packages (from baserow==1.10.2) (3.13.1)
Requirement already satisfied: antlr4-python3-runtime in /nix/store/69gcp09p67irnl4f0j2zhif8gi26chny-python3.10-antlr4-python3-runtime-4.8/lib/python3.10/site-packages (from baserow==1.10.2) (4.8)
Requirement already satisfied: drf-spectacular in /nix/store/csancx65hh18inwkr4kpsz0aqvqbi4gn-python3.10-drf-spectacular-0.22.1/lib/python3.10/site-packages (from baserow==1.10.2) (0.22.1)
Requirement already satisfied: pyasn1 in /nix/store/b88c4rmi5y5wr79gxx635vnbizhz0zp4-python3.10-pyasn1-0.4.8/lib/python3.10/site-packages (from baserow==1.10.2) (0.4.8)
Requirement already satisfied: pyparsing in /nix/store/gsgdb9hhzgpn4mlsq6xiz64rgizljwxp-python3.10-pyparsing-3.0.9/lib/python3.10/site-packages (from baserow==1.10.2) (3.0.9)
Requirement already satisfied: inflection in /nix/store/rqlxng1d1hv79yfyh6hnihkmn5akfj7w-python3.10-inflection-0.5.1/lib/python3.10/site-packages (from baserow==1.10.2) (0.5.1)
Requirement already satisfied: regex in /nix/store/vwmqyqfq6pf9vs03lj131k1h8fj9q07w-python3.10-regex-2022.3.2/lib/python3.10/site-packages (from baserow==1.10.2) (2022.3.2)
Requirement already satisfied: jmespath in /nix/store/bl1gb6aw4a92f1q5kiax59sgnikwm1al-python3.10-jmespath-1.0.1/lib/python3.10/site-packages (from baserow==1.10.2) (1.0.1)
Requirement already satisfied: hyperlink in /nix/store/9gsvbchdjbyxyfiwhsy4236g82mi0k8a-python3.10-hyperlink-21.0.0/lib/python3.10/site-packages (from baserow==1.10.2) (21.0.0)
Requirement already satisfied: six in /nix/store/p6q3fy179cjd206v2capr9krxyc0cgv8-python3.10-six-1.16.0/lib/python3.10/site-packages (from baserow==1.10.2) (1.16.0)
Requirement already satisfied: requests in /nix/store/0lfjnldd0rvbr8w2pfd7bc7k4hc9jrjg-python3.10-requests-2.28.1/lib/python3.10/site-packages (from baserow==1.10.2) (2.28.1)
Requirement already satisfied: django in /nix/store/6lfkgxn2s5d95wvz9dzmryh0paxyfi6j-python3.10-django-3.2.15/lib/python3.10/site-packages (from baserow==1.10.2) (3.2.15)
Requirement already satisfied: attrs in /nix/store/giddxnzhqsnw66ivlhbx99yclzgy9866-python3.10-attrs-22.1.0/lib/python3.10/site-packages (from baserow==1.10.2) (22.1.0)
Requirement already satisfied: django-cors-headers in /nix/store/3dbm4ddrjy4pjychbgy82y1hfilx8d5d-python3.10-django-cors-headers-3.7.0/lib/python3.10/site-packages (from baserow==1.10.2) (3.7.0)
Requirement already satisfied: importlib-metadata in /nix/store/mafnvxffc1mnzi0anh9rpjriawynpgvg-python3.10-importlib-metadata-4.12.0/lib/python3.10/site-packages (from baserow==1.10.2) (4.12.0)
Requirement already satisfied: netifaces in /nix/store/gi77dzksxmmqvj7wv49g0p50pxa9aaxc-python3.10-netifaces-0.11.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.11.0)
Requirement already satisfied: python-dateutil in /nix/store/hkjby4wrgv0l2p1r68kzzdsqz3jf4xpi-python3.10-python-dateutil-2.8.2/lib/python3.10/site-packages (from baserow==1.10.2) (2.8.2)
Requirement already satisfied: python-dotenv in /nix/store/laq3qg1p7zg6ggrp0nzj3k85wmrxa062-python3.10-python-dotenv-0.20.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.20.0)
Requirement already satisfied: tqdm in /nix/store/yhg3js2zfy678rvvgrhzs0fpd7p8vwmi-python3.10-tqdm-4.64.0/lib/python3.10/site-packages (from baserow==1.10.2) (4.64.0)
Requirement already satisfied: python-crontab in /nix/store/lng51sbk3f8gfg6zz1gv9ysikcd4mh40-python3.10-python-crontab-2.6.0/lib/python3.10/site-packages (from baserow==1.10.2) (2.6.0)
Requirement already satisfied: psutil in /nix/store/zb2khd274jb094virph139xldqzwrnin-python3.10-psutil-5.9.1/lib/python3.10/site-packages (from baserow==1.10.2) (5.9.1)
Requirement already satisfied: aioredis in /nix/store/7syvgfzlfxxpfx1q2896a2bh7zix2dgs-python3.10-aioredis-2.0.1/lib/python3.10/site-packages (from baserow==1.10.2) (2.0.1)
Requirement already satisfied: h11 in /nix/store/d7g1d2nnm890a8nmgzbh7cxn53ibdxdx-python3.10-h11-0.13.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.13.0)
Requirement already satisfied: prompt-toolkit in /nix/store/ppaksr3idcbi0zc816pzdv4kg80vqizr-python3.10-prompt-toolkit-3.0.30/lib/python3.10/site-packages (from baserow==1.10.2) (3.0.30)
Requirement already satisfied: zope.interface in /nix/store/b7741mzxw3igk5w2ymnhm5pf6f51n17q-python3.10-zope.interface-5.4.0/lib/python3.10/site-packages (from baserow==1.10.2) (5.4.0)
Requirement already satisfied: amqp in /nix/store/m3plygxmbsks3gs7d5qg5qmks4nyxx4n-python3.10-amqp-5.1.1/lib/python3.10/site-packages (from baserow==1.10.2) (5.1.1)
Requirement already satisfied: httptools in /nix/store/3xznaa1aipk2khf29jkr0sr6pwh4hv2a-python3.10-httptools-0.4.0/lib/python3.10/site-packages (from baserow==1.10.2) (0.4.0)
Requirement already satisfied: setuptools in /nix/store/1pxd3xyarxfr6bxrkz2px70j59pa4z04-python3.10-setuptools-63.2.0/lib/python3.10/site-packages (from autobahn->baserow==1.10.2) (63.2.0.post0)
Requirement already satisfied: tzdata in /nix/store/5gssp20nzfi32aly6xrjqbr1j26cjnx6-python3.10-tzdata-2022.1/lib/python3.10/site-packages (from django-celery-beat->baserow==1.10.2) (2022.1)
INFO: pip is looking at multiple versions of unicodecsv to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of tqdm to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of text-unidecode to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of tenacity to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of regex to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of python-dotenv to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pycparser to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pyasn1-modules to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of psycopg2 to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of psutil to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of prompt-toolkit to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pillow to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pyasn1 to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of ndg-httpsclient to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of itsdangerous to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of importlib-resources to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of zipp to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of importlib-metadata to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of httptools to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of hiredis to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of h11 to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of gunicorn to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of faker to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of uritemplate to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pyyaml to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pyrsistent to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of jsonschema to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of inflection to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of drf-spectacular to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pyjwt[crypto] to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of drf-jwt to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of djangorestframework to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-storages to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-redis to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-health-check to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-cors-headers to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-celery-email to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of python-crontab to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-timezone-field to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-celery-beat to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django-appconf to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of dj-database-url to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of msgpack to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of channels-redis to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of zope-interface to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of typing-extensions to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of service-identity to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pyopenssl to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of incremental to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of constantly to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of twisted[tls] to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of sqlparse to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of django to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of daphne to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of channels to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pytz to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of kombu to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of click-repl to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of click-plugins to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of click-didyoumean to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of click to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of celery[redis] to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of wrapt to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of pyparsing to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of packaging to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of deprecated to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of redis to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of celery-redbeat to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of cached-property to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of six to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of s3transfer to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of python-dateutil to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of jmespath to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of botocore to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of boto3 to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of billiard to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of automat to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of txaio to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of hyperlink to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of cffi to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of cryptography to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of autobahn to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of attrs to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of async-timeout to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of asgiref to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of antlr4-python3-runtime to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of vine to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of amqp to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of aioredis to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of urllib3 to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of idna to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of charset-normalizer to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of certifi to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of requests to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of netifaces to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of advocate to determine which version is compatible with other requirements. This could take a while.
INFO: pip is looking at multiple versions of baserow to determine which version is compatible with other requirements. This could take a while.
ERROR: Could not find a version that satisfies the requirement watchfiles>=0.13; extra == "standard" (from uvicorn[standard]) (from versions: none)
ERROR: No matching distribution found for watchfiles>=0.13; extra == "standard"
```

is the new error after this and I'm not sure adding `watchfiles` would fix anything.

I opened #188872 to show what I have done.
