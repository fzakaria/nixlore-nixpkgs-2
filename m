From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.owslib: 0.26.0 -> 0.27.2
Date: Mon, 29 Aug 2022 14:53:17 +0000
Message-ID: <188793.c1230423405@nixpkgs.nixlore.dev>
In-Reply-To: <188793@nixpkgs.nixlore.dev>
References: <188793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188793#issuecomment-1230423405
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failures for me on macos 10.15:
```
__________________________ test_ogcapi_records_pycsw ___________________________

    @pytest.mark.online
    @pytest.mark.skipif(not service_ok(SERVICE_URL),
                        reason='service is unreachable')
    def test_ogcapi_records_pycsw():
        w = Records(SERVICE_URL)
    
        assert w.url == 'https://demo.pycsw.org/cite/'
        assert w.url_query_string is None
    
        api = w.api()
        assert api['components']['parameters'] is not None
        paths = api['paths']
        assert paths is not None
        assert paths['/collections/{collectionId}'] is not None
    
        conformance = w.conformance()
        assert len(conformance['conformsTo']) == 12
    
        collections = w.collections()
        assert len(collections) > 0
    
        record_collections = w.records()
        assert record_collections == ['metadata:main']
    
        pycsw_cite_demo = w.collection('metadata:main')
        assert pycsw_cite_demo['id'] == 'metadata:main'
        assert pycsw_cite_demo['title'] == 'pycsw OGC CITE demo and Reference Implementation'  # noqa
        assert pycsw_cite_demo['itemType'] == 'record'
        assert w.request == 'https://demo.pycsw.org/cite/collections/metadata:main'  # noqa
        assert w.response is not None
        assert isinstance(w.response, dict)
    
        pycsw_cite_demo_queryables = w.collection_queryables('metadata:main')
>       assert len(pycsw_cite_demo_queryables['properties'].keys()) == 11
E       AssertionError: assert 12 == 11
E        +  where 12 = len(dict_keys(['geometry', 'type', 'title', 'keywords', 'parentidentifier', 'time_begin', 'time_end', 'date', 'platform', 'instrument', 'sensortype', 'edition']))
E        +    where dict_keys(['geometry', 'type', 'title', 'keywords', 'parentidentifier', 'time_begin', 'time_end', 'date', 'platform', 'instrument', 'sensortype', 'edition']) = <built-in method keys of dict object at 0x113dafe00>()
E        +      where <built-in method keys of dict object at 0x113dafe00> = {'date': {'title': 'date', 'type': 'string'}, 'edition': {'title': 'edition', 'type': 'string'}, 'geometry': {'$ref': 'https://geojson.org/schema/Polygon.json'}, 'instrument': {'title': 'instrument', 'type': 'string'}, ...}.keys
```
similar for test `test_ogcapi_records_pygeoapi`
