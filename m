From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] grafana: 8.2.5 -> 8.3.1
Date: Wed, 08 Dec 2021 12:07:10 +0000
Message-ID: <148585.c988755212@nixpkgs.nixlore.dev>
In-Reply-To: <148585@nixpkgs.nixlore.dev>
References: <148585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148585#issuecomment-988755212
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated nixpkgs from `github:NixOS/nixpkgs/28d078b0236b1a0e7217cefde978aa052adb3121` to `github:NixOS/nixpkgs/87bf98f55114ec541b1e09b60e8588ac4924b99a` and a `nixos-rebuild switch` decided to build Grafana and failed with the following log (last 50 lines):

```
=== RUN   TestScuemataBasics
=== RUN   TestScuemataBasics/basedash
=== RUN   TestScuemataBasics/basedash/0.0
=== RUN   TestScuemataBasics/basedash/0.0/Exists
=== RUN   TestScuemataBasics/basedash/0.0/Validate
=== RUN   TestScuemataBasics/distdash
=== RUN   TestScuemataBasics/distdash/0.0
=== RUN   TestScuemataBasics/distdash/0.0/Exists
=== RUN   TestScuemataBasics/distdash/0.0/Validate
--- PASS: TestScuemataBasics (3.97s)
    --- PASS: TestScuemataBasics/basedash (0.00s)
        --- PASS: TestScuemataBasics/basedash/0.0 (0.00s)
            --- PASS: TestScuemataBasics/basedash/0.0/Exists (0.00s)
            --- PASS: TestScuemataBasics/basedash/0.0/Validate (0.00s)
    --- PASS: TestScuemataBasics/distdash (0.00s)
        --- PASS: TestScuemataBasics/distdash/0.0 (0.00s)
            --- PASS: TestScuemataBasics/distdash/0.0/Exists (0.00s)
            --- PASS: TestScuemataBasics/distdash/0.0/Validate (0.00s)
=== RUN   TestDevenvDashboardValidity
=== RUN   TestDevenvDashboardValidity/base
=== PAUSE TestDevenvDashboardValidity/base
=== RUN   TestDevenvDashboardValidity/dist
=== PAUSE TestDevenvDashboardValidity/dist
=== CONT  TestDevenvDashboardValidity/base
=== CONT  TestDevenvDashboardValidity/dist
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/alerting/testdata_alerts.json
=== RUN   TestDevenvDashboardValidity/base/all-panels.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/alerting/testdata_alerts.json
=== RUN   TestDevenvDashboardValidity/dist/all-panels.json
=== RUN   TestDevenvDashboardValidity/base/elasticsearch_compare.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v2.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v5.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v56.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v6.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v6_filebeat.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v7.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v7_filebeat.json
    load_test.go:65: schemaVersion is 22, older than 30, skipping ../../../devenv/dev-dashboards/datasource-influxdb/influxdb-logs.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/datasource-influxdb/influxdb-templated.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mssql/mssql_fakedata.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mssql/mssql_unittest.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mysql/mysql_fakedata.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mysql/mysql_unittest.json
    load_test.go:65: schemaVersion is 22, older than 30, skipping ../../../devenv/dev-dashboards/datasource-opentsdb/opentsdb.json
=== RUN   TestDevenvDashboardValidity/base/opentsdb_v2.3.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-postgres/postgres_fakedata.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/datasource-postgres/postgres_unittest.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/bar-gauge-demo2.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/demo1.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/new_features_in_v62.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/new_features_in_v74.json
=== RUN   TestDevenvDashboardValidity/base/new_features_in_v8.json
=== RUN   TestDevenvDashboardValidity/dist/elasticsearch_compare.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/global-variables-and-interpolation.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/templating-dashboard-links-and-variables.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/templating-textbox-e2e-scenarios.json
    load_test.go:65: schemaVersion is 20, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-datalinks.json
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-nested-variables-drilldown.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-nested-variables.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-repeating.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-variables-textbox.json
    load_test.go:65: schemaVersion is 22, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-variables-that-update-on-time-change.json
=== RUN   TestDevenvDashboardValidity/base/home.json
=== RUN   TestDevenvDashboardValidity/base/barchart-autosizing.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-bargauge/bar_gauge_demo.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-bargauge/panel_tests_bar_gauge.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/panel-bargauge/panel_tests_bar_gauge2.json
=== RUN   TestDevenvDashboardValidity/base/candlestick.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/auto_decimals.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/color_modes.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/lazy_loading.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/linked-viz.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/panels_without_title.json
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/shared_queries.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-gauge/gauge-multi-series.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-gauge/gauge_tests.json
=== RUN   TestDevenvDashboardValidity/base/geomap_multi-layers.json
=== RUN   TestDevenvDashboardValidity/base/panel-geomap.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-gradient-area-fills.json
=== RUN   TestDevenvDashboardValidity/base/graph-ng-by-value-color-schemes.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-gradient-area.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-hue-gradients.json
=== RUN   TestDevenvDashboardValidity/base/graph-ng-nulls.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-soft-limits.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-stacking.json
    load_test.go:65: schemaVersion is 29, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-thresholds.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-time.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-yaxis-ticks.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng.json
    load_test.go:65: schemaVersion is 28, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-shared-tooltip-cursor-position.json
    load_test.go:65: schemaVersion is 28, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-shared-tooltips.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-time-regions.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph_tests.json
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph_y_axis.json
=== RUN   TestDevenvDashboardValidity/base/histogram_tests.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-library/panel-library.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-piechart/panel_test_piechart.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/panel-polystat/polystat_test.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/panel-stat/panel-stat-tests.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/panel-table/table_tests.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-table/table_tests_new.json
=== RUN   TestDevenvDashboardValidity/base/timeline-demo.json
=== RUN   TestDevenvDashboardValidity/base/timeline-modes.json
=== CONT  TestDevenvDashboardValidity/base
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/scenarios/slow_queries_and_annotations.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/scenarios/time_zone_support.json
=== RUN   TestDevenvDashboardValidity/base/config-from-query.json
=== RUN   TestDevenvDashboardValidity/base/rows-to-fields.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v2.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v5.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v56.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v6.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v6_filebeat.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v7.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/datasource-elasticsearch/elasticsearch_v7_filebeat.json
    load_test.go:65: schemaVersion is 22, older than 30, skipping ../../../devenv/dev-dashboards/datasource-influxdb/influxdb-logs.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/datasource-influxdb/influxdb-templated.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mssql/mssql_fakedata.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mssql/mssql_unittest.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mysql/mysql_fakedata.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/datasource-mysql/mysql_unittest.json
    load_test.go:65: schemaVersion is 22, older than 30, skipping ../../../devenv/dev-dashboards/datasource-opentsdb/opentsdb.json
=== RUN   TestDevenvDashboardValidity/dist/opentsdb_v2.3.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-postgres/postgres_fakedata.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/datasource-postgres/postgres_unittest.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/bar-gauge-demo2.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/demo1.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/new_features_in_v62.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/datasource-testdata/new_features_in_v74.json
=== RUN   TestDevenvDashboardValidity/dist/new_features_in_v8.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/global-variables-and-interpolation.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/templating-dashboard-links-and-variables.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/templating-textbox-e2e-scenarios.json
    load_test.go:65: schemaVersion is 20, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-datalinks.json
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-nested-variables-drilldown.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-nested-variables.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-repeating.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-variables-textbox.json
    load_test.go:65: schemaVersion is 22, older than 30, skipping ../../../devenv/dev-dashboards/feature-templating/testdata-variables-that-update-on-time-change.json
=== RUN   TestDevenvDashboardValidity/dist/home.json
=== RUN   TestDevenvDashboardValidity/dist/barchart-autosizing.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-bargauge/bar_gauge_demo.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-bargauge/panel_tests_bar_gauge.json
    load_test.go:65: schemaVersion is 21, older than 30, skipping ../../../devenv/dev-dashboards/panel-bargauge/panel_tests_bar_gauge2.json
=== RUN   TestDevenvDashboardValidity/dist/candlestick.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/auto_decimals.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/color_modes.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/lazy_loading.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/linked-viz.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/panels_without_title.json
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/panel-common/shared_queries.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-gauge/gauge-multi-series.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-gauge/gauge_tests.json
=== RUN   TestDevenvDashboardValidity/dist/geomap_multi-layers.json
=== RUN   TestDevenvDashboardValidity/dist/panel-geomap.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-gradient-area-fills.json
=== RUN   TestDevenvDashboardValidity/dist/graph-ng-by-value-color-schemes.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-gradient-area.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-hue-gradients.json
=== RUN   TestDevenvDashboardValidity/dist/graph-ng-nulls.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-soft-limits.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-stacking.json
    load_test.go:65: schemaVersion is 29, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-thresholds.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-time.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng-yaxis-ticks.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-ng.json
    load_test.go:65: schemaVersion is 28, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-shared-tooltip-cursor-position.json
    load_test.go:65: schemaVersion is 28, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-shared-tooltips.json
    load_test.go:65: schemaVersion is 18, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph-time-regions.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph_tests.json
    load_test.go:65: schemaVersion is 19, older than 30, skipping ../../../devenv/dev-dashboards/panel-graph/graph_y_axis.json
=== RUN   TestDevenvDashboardValidity/dist/histogram_tests.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-library/panel-library.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-piechart/panel_test_piechart.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/panel-polystat/polystat_test.json
    load_test.go:65: schemaVersion is 26, older than 30, skipping ../../../devenv/dev-dashboards/panel-stat/panel-stat-tests.json
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/panel-table/table_tests.json
    load_test.go:65: schemaVersion is 27, older than 30, skipping ../../../devenv/dev-dashboards/panel-table/table_tests_new.json
=== RUN   TestDevenvDashboardValidity/dist/timeline-demo.json
=== RUN   TestDevenvDashboardValidity/dist/timeline-modes.json
=== CONT  TestDevenvDashboardValidity/dist
    load_test.go:65: schemaVersion is 16, older than 30, skipping ../../../devenv/dev-dashboards/scenarios/slow_queries_and_annotations.json
    load_test.go:65: schemaVersion is 25, older than 30, skipping ../../../devenv/dev-dashboards/scenarios/time_zone_support.json
=== RUN   TestDevenvDashboardValidity/dist/config-from-query.json
=== RUN   TestDevenvDashboardValidity/dist/rows-to-fields.json
--- PASS: TestDevenvDashboardValidity (4.85s)
    --- PASS: TestDevenvDashboardValidity/base (0.80s)
        --- PASS: TestDevenvDashboardValidity/base/all-panels.json (0.02s)
        --- PASS: TestDevenvDashboardValidity/base/elasticsearch_compare.json (0.33s)
        --- PASS: TestDevenvDashboardValidity/base/opentsdb_v2.3.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/new_features_in_v8.json (0.13s)
        --- PASS: TestDevenvDashboardValidity/base/home.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/barchart-autosizing.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/candlestick.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/geomap_multi-layers.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/panel-geomap.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/graph-ng-by-value-color-schemes.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/graph-ng-nulls.json (0.02s)
        --- PASS: TestDevenvDashboardValidity/base/histogram_tests.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/timeline-demo.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/timeline-modes.json (0.01s)
        --- PASS: TestDevenvDashboardValidity/base/config-from-query.json (0.03s)
        --- PASS: TestDevenvDashboardValidity/base/rows-to-fields.json (0.04s)
    --- PASS: TestDevenvDashboardValidity/dist (4.91s)
        --- PASS: TestDevenvDashboardValidity/dist/all-panels.json (0.50s)
        --- PASS: TestDevenvDashboardValidity/dist/elasticsearch_compare.json (2.27s)
        --- PASS: TestDevenvDashboardValidity/dist/opentsdb_v2.3.json (0.06s)
        --- PASS: TestDevenvDashboardValidity/dist/new_features_in_v8.json (0.57s)
        --- PASS: TestDevenvDashboardValidity/dist/home.json (0.16s)
        --- PASS: TestDevenvDashboardValidity/dist/barchart-autosizing.json (0.15s)
        --- PASS: TestDevenvDashboardValidity/dist/candlestick.json (0.09s)
        --- PASS: TestDevenvDashboardValidity/dist/geomap_multi-layers.json (0.05s)
        --- PASS: TestDevenvDashboardValidity/dist/panel-geomap.json (0.07s)
        --- PASS: TestDevenvDashboardValidity/dist/graph-ng-by-value-color-schemes.json (0.14s)
        --- PASS: TestDevenvDashboardValidity/dist/graph-ng-nulls.json (0.12s)
        --- PASS: TestDevenvDashboardValidity/dist/histogram_tests.json (0.18s)
        --- PASS: TestDevenvDashboardValidity/dist/timeline-demo.json (0.07s)
        --- PASS: TestDevenvDashboardValidity/dist/timeline-modes.json (0.05s)
        --- PASS: TestDevenvDashboardValidity/dist/config-from-query.json (0.11s)
        --- PASS: TestDevenvDashboardValidity/dist/rows-to-fields.json (0.14s)
=== RUN   TestUpdateDevenvDashboardGoldenFiles
--- PASS: TestUpdateDevenvDashboardGoldenFiles (0.00s)
=== RUN   TestDevenvDashboardTrimApplyDefaults
=== RUN   TestDevenvDashboardTrimApplyDefaults/defaults
=== PAUSE TestDevenvDashboardTrimApplyDefaults/defaults
=== CONT  TestDevenvDashboardTrimApplyDefaults/defaults
=== RUN   TestDevenvDashboardTrimApplyDefaults/defaults/all-panels.json
=== RUN   TestDevenvDashboardTrimApplyDefaults/defaults/barchart-autosizing.json
FAIL	github.com/grafana/grafana/pkg/schema/load	23.352s
FAIL
```
